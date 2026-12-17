#!/usr/bin/env python3
"""Build deterministic multi-format country IP lists from NetAtlas country JSON."""
import argparse
import concurrent.futures
import html.parser
import ipaddress
import json
from pathlib import Path
import re
import sys
import tempfile
import time
import urllib.error
import urllib.request

BASE = 'https://netatlas.negincloud.com'
INDEX = BASE + '/downloads'
CODE = re.compile(r'[a-z]{2}\Z')
MAX_BYTES = 16 * 1024 * 1024


class CountryIndex(html.parser.HTMLParser):
    def __init__(self):
        super().__init__()
        self.codes = set()
        self.names = {}
        self.current = None
        self.label = []

    def handle_starttag(self, tag, attrs):
        if tag != 'a':
            return
        href = dict(attrs).get('href', '')
        match = re.fullmatch(r'/downloads/([a-z]{2})', href)
        if match:
            self.codes.add(match.group(1))
            self.current = match.group(1)
            self.label = []

    def handle_data(self, data):
        if self.current:
            self.label.append(data)

    def handle_endtag(self, tag):
        if tag == 'a' and self.current:
            label = ' '.join(''.join(self.label).split())
            self.names[self.current] = re.sub(r'\s*\([A-Z]{2}\)$', '', label) or self.current.upper()
            self.current = None


def fetch(url):
    for attempt in range(3):
        try:
            request = urllib.request.Request(url, headers={'User-Agent': 'NetAtlas-Country-IP-Lists/3.0'})
            with urllib.request.urlopen(request, timeout=30) as resp:
                if resp.status != 200 or not resp.geturl().startswith(BASE + '/'):
                    raise ValueError(f'unexpected response for {url}')
                raw = resp.read(MAX_BYTES + 1)
            if len(raw) > MAX_BYTES:
                raise ValueError(f'response too large for {url}')
            return raw.decode('utf-8')
        except (urllib.error.URLError, TimeoutError, OSError) as exc:
            if attempt == 2:
                raise RuntimeError(f'could not fetch {url}: {exc}') from exc
            time.sleep(2 ** attempt)


def discover(page):
    parser = CountryIndex()
    parser.feed(page)
    if len(parser.codes) < 200 or 'ir' not in parser.codes:
        raise ValueError('incomplete NetAtlas country index')
    return sorted(parser.codes)


def validated_networks(data, key, version):
    entries = data.get(key)
    if not isinstance(entries, list):
        raise ValueError(f'{key} is not a list')
    result = set()
    for item in entries:
        if not isinstance(item, str) or '/' not in item:
            raise ValueError(f'invalid {key} prefix')
        net = ipaddress.ip_network(item, strict=True)
        if net.version != version or net.prefixlen == 0:
            raise ValueError(f'wrong family or default route in {key}: {item}')
        result.add(net)
    return sorted(result, key=lambda n: (int(n.network_address), n.prefixlen))


def country_data(code, text):
    if not CODE.fullmatch(code):
        raise ValueError('invalid country code')
    data = json.loads(text)
    if not isinstance(data, dict) or data.get('country_code') != code:
        raise ValueError(f'country code mismatch: {code}')
    v4 = validated_networks(data, 'ipv4', 4)
    v6 = validated_networks(data, 'ipv6', 6)
    if not v4 and not v6:
        raise ValueError(f'{code}: both address families are empty')
    if code == 'ir' and (not v4 or not v6):
        raise ValueError('Iran requires both families for legacy compatibility')
    return v4, v6


def render(code, v4, v6):
    name = 'Iran' if code == 'ir' else code.upper()
    lines = [f'# NetAtlas country list: {code.upper()}',
             f'# Source: {BASE}/downloads/{code}',
             f'# Data: {BASE}/json_lists/{code}.json',
             '# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas',
             f'# IPv4 prefixes: {len(v4)} | IPv6 prefixes: {len(v6)}']
    for path, prefixes, family in [('ip', v4, 'IPv4'), ('ipv6', v6, 'IPv6')]:
        if not prefixes:
            lines.append(f'# {family}: no prefixes supplied; existing router entries are not removed.')
            continue
        menu = f'/{path} firewall address-list'
        lines.extend([f'{menu} remove [{menu} find list={name}]', menu])
        lines.extend(f':do {{ add address={prefix} list={name}}} on-error={{}}' for prefix in prefixes)
    return '\n'.join(lines) + '\n'


def render_formats(code, v4, v6):
    files = {'country.json': json.dumps({
        'country_code': code, 'source': f'{BASE}/downloads/{code}',
        'ipv4': [str(n) for n in v4], 'ipv6': [str(n) for n in v6]
    }, indent=2) + '\n'}
    for version, prefixes in [(4, v4), (6, v6)]:
        family = f'ipv{version}'
        name = f'{code}_{family}'
        group = f'{code.upper()}_{family}'
        header = f'# NetAtlas {code.upper()} {family} | {BASE}/downloads/{code}\n'
        files[f'{family}.cidr'] = ''.join(f'{n}\n' for n in prefixes)
        if not prefixes:
            for ext in ('rsc', 'conf', 'nft', 'ipset'):
                files[f'{family}.{ext}'] = header + '# No prefixes supplied; no changes made.\n'
            continue
        menu = '/ip firewall address-list' if version == 4 else '/ipv6 firewall address-list'
        files[f'{family}.rsc'] = header + f'{menu}\nremove [find list="{name}"]\n' + ''.join(
            f'add list="{name}" address={n}\n' for n in prefixes)
        suffix = '' if version == 4 else '6'
        objects = []
        forti = [header.rstrip(), f'config firewall address{suffix}']
        for i, n in enumerate(prefixes, 1):
            obj = f'{group}_{i}'
            objects.append(f'"{obj}"')
            value = f'subnet {n.network_address} {n.netmask}' if version == 4 else f'ip6 {n}'
            forti.extend([f'    edit "{obj}"', f'        set {value}', '    next'])
        forti.extend(['end', f'config firewall addrgrp{suffix}', f'    edit "{group}"',
                      '        set member ' + ' '.join(objects), '    next', 'end'])
        files[f'{family}.conf'] = '\n'.join(forti) + '\n'
        files[f'{family}.nft'] = header + f'define {name} = {{ ' + ', '.join(map(str, prefixes)) + ' }\n'
        inet = 'inet' if version == 4 else 'inet6'
        files[f'{family}.ipset'] = header + f'create {name} hash:net family {inet} hashsize 1024 maxelem 262144 -exist\n' + ''.join(
            f'add {name} {n} -exist\n' for n in prefixes)
    return files


def download(code):
    v4, v6 = country_data(code, fetch(f'{BASE}/json_lists/{code}.json'))
    return code, render(code, v4, v6), len(v4), len(v6), render_formats(code, v4, v6)


def write_atomic(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(mode='w', encoding='utf-8', newline='\n', dir=path.parent, delete=False) as f:
        temp = Path(f.name)
        f.write(text)
    try:
        temp.replace(path)
    finally:
        temp.unlink(missing_ok=True)


def sync_all(root, workers=4):
    page = fetch(INDEX)
    codes = discover(page)
    parser = CountryIndex()
    parser.feed(page)
    previous_path = root / 'countries' / 'index.json'
    previous = json.loads(previous_path.read_text())['countries'] if previous_path.exists() else {}
    if set(previous) - {code.upper() for code in codes}:
        raise ValueError('country index lost previously published entries; preserving existing lists')
    results = {}
    # Complete and validate every download before modifying any repository files.
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        futures = {pool.submit(download, code): code for code in codes}
        for future in concurrent.futures.as_completed(futures):
            code, content, v4, v6, formats = future.result()
            results[code] = (content, v4, v6, formats)
            if len(results) % 25 == 0 or len(results) == len(codes):
                print(f'Validated {len(results)}/{len(codes)} countries', file=sys.stderr, flush=True)
    manifest = {'source': INDEX, 'countries': {}}
    for code in codes:
        content, v4, v6, formats = results[code]
        key = code.upper()
        rel = f'countries/{key}/list.rsc'
        manifest['countries'][key] = {'routeros': rel, 'ipv4': v4, 'ipv6': v6,
                                      'source': f'{BASE}/downloads/{code}', 'address_list': 'Iran' if code == 'ir' else key}
        manifest['countries'][key]['name'] = parser.names.get(code, key)
        manifest['countries'][key]['files'] = {name: f'countries/{key}/{name}' for name in sorted(formats)}
        write_atomic(root / rel, content)
        for name, data in formats.items():
            write_atomic(root / 'countries' / key / name, data)
    write_atomic(root / 'list.rsc', results['ir'][0])
    write_atomic(previous_path, json.dumps(manifest, indent=2, sort_keys=True) + '\n')
    print(f'Published {len(codes)} country lists; Iran compatibility file preserved.', file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--all', action='store_true', help='sync all discovered country lists')
    parser.add_argument('--country', default='ir', help='single country ISO code (stdout)')
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parent)
    parser.add_argument('--workers', type=int, default=4, choices=range(1, 9))
    args = parser.parse_args()
    try:
        if args.all:
            sync_all(args.root, args.workers)
        else:
            code = args.country.lower()
            if not CODE.fullmatch(code):
                raise ValueError('country must be a two-letter code')
            _, result, _, _, _ = download(code)
            sys.stdout.write(result)
    except (ValueError, RuntimeError, OSError) as exc:
        print(f'NetAtlas synchronization failed: {exc}', file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
