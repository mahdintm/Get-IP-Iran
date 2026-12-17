#!/usr/bin/env python3
"""Build a static, searchable, no-dependency GitHub Pages download catalog."""
import argparse
import html
import json
from pathlib import Path
import shutil

URL = 'https://mahdintm.github.io/netatlas-country-ip-lists/'


def build(root, output):
    countries = json.loads((root / 'countries/index.json').read_text())['countries']
    output.mkdir(parents=True, exist_ok=True)
    shutil.copytree(root / 'countries', output / 'countries', dirs_exist_ok=True)
    rows = []
    for code, data in sorted(countries.items(), key=lambda item: item[1]['name'].casefold()):
        name = html.escape(data['name'])
        query = html.escape((code + ' ' + data['name']).lower(), quote=True)
        for path in data['files'].values():
            if not (root / path).is_file():
                raise ValueError(f'Missing download: {path}')
        rows.append(f'<tr data-code="{code}" data-search="{query}"><td><span class="country-code">{code}</span>{name}</td>'
                    f'<td>{data["ipv4"]:,}</td><td>{data["ipv6"]:,}</td>'
                    f'<td class="downloads"><a class="download" href="countries/{code}/ipv4.cidr" download="{code}-ipv4.cidr">Download ↓</a></td>'
                    f'<td><a href="{html.escape(data["source"], quote=True)}">NetAtlas ↗</a></td></tr>')
    stats = [(len(countries), 'Countries & regions'), (sum(d['ipv4'] for d in countries.values()), 'IPv4 prefixes'),
             (sum(d['ipv6'] for d in countries.values()), 'IPv6 prefixes'), (6, 'Download formats')]
    template = (root / 'site/index.html').read_text()
    template = template.replace('{{STATS}}', ''.join(f'<div class="stat"><strong>{n:,}</strong><span>{label}</span></div>' for n,label in stats))
    template = template.replace('{{COUNT}}', str(len(countries))).replace('{{ROWS}}', '\n'.join(rows))
    (output / 'index.html').write_text(template, encoding='utf-8')
    for asset in ('style.css', 'app.js'):
        shutil.copyfile(root / 'site' / asset, output / asset)
    (output / 'sitemap.xml').write_text('<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"><url><loc>' + URL + '</loc></url></urlset>\n')
    (output / '.nojekyll').touch()
    print(f'Built download catalog for {len(countries)} regions')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', type=Path, default=Path(__file__).resolve().parent)
    p.add_argument('--output', type=Path, default=Path('_site'))
    args = p.parse_args()
    build(args.root, args.output)
