import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import sync


def payload(code='ir', v4=None, v6=None):
    return json.dumps({'country_code': code, 'ipv4': ['192.0.2.0/24'] if v4 is None else v4,
                       'ipv6': ['2001:db8::/32'] if v6 is None else v6})


class SyncTests(unittest.TestCase):
    def test_valid_country_both_families(self):
        a, b = sync.country_data('ir', payload())
        out = sync.render('ir', a, b)
        self.assertIn('list=Iran', out)
        self.assertIn('192.0.2.0/24', out)
        self.assertIn('2001:db8::/32', out)
        self.assertIn('/json_lists/ir.json', out)

    def test_other_country_name(self):
        a, b = sync.country_data('de', payload('de'))
        self.assertIn('list=DE', sync.render('de', a, b))

    def test_empty_family_preserves_router_entries(self):
        a, b = sync.country_data('de', payload('de', v6=[]))
        out = sync.render('de', a, b)
        self.assertNotIn('/ipv6 firewall address-list remove', out)
        self.assertIn('no prefixes supplied', out)

    def test_iran_requires_both_families(self):
        with self.assertRaises(ValueError):
            sync.country_data('ir', payload(v6=[]))

    def test_empty_both(self):
        with self.assertRaises(ValueError):
            sync.country_data('de', payload('de', [], []))

    def test_wrong_code_and_schema(self):
        for raw in [payload('de'), '{}', '{', '[]']:
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                sync.country_data('ir', raw)

    def test_invalid_prefixes(self):
        for invalid in ['0.0.0.0/0', '192.0.2.1/24', '2001:db8::/32', 'not-an-ip', '192.0.2.0/24; /system reboot']:
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                sync.country_data('ir', payload(v4=[invalid]))

    def test_deterministic_deduplication(self):
        a, b = sync.country_data('ir', payload(v4=['198.51.100.0/24', '192.0.2.0/24', '192.0.2.0/24']))
        x, y = sync.country_data('ir', payload(v4=['192.0.2.0/24', '198.51.100.0/24']))
        self.assertEqual(sync.render('ir', a, b), sync.render('ir', x, y))

    def test_index_validation(self):
        with self.assertRaises(ValueError):
            sync.discover('<a href="/downloads/ir">Iran</a>')
        country_codes = [a+b for a in 'abcdefghijklmnopqrstuvwxyz' for b in 'abcdefghijklmnopqrstuvwxyz'][:235] + ['ir']
        html = ''.join(f'<a href="/downloads/{c}">{c}</a>' for c in country_codes)
        self.assertEqual(set(sync.discover(html)), set(country_codes))

    def test_fetch_failure_keeps_previous(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            (root / 'list.rsc').write_text('known-good')
            with patch('sync.fetch', return_value=''), patch('sync.discover', return_value=['de', 'ir']), patch('sync.download', side_effect=ValueError('bad input')):
                with self.assertRaises(ValueError):
                    sync.sync_all(root, 1)
            self.assertEqual((root / 'list.rsc').read_text(), 'known-good')
            self.assertFalse((root / 'countries').exists())

    def test_manifest_loss_keeps_previous(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            (root / 'countries').mkdir()
            (root / 'countries/index.json').write_text(json.dumps({'countries': {'IR': {}, 'DE': {}}}))
            with patch('sync.fetch', return_value=''), patch('sync.discover', return_value=['ir']), patch('sync.download') as download:
                with self.assertRaises(ValueError):
                    sync.sync_all(root, 1)
                download.assert_not_called()

    def test_all_formats(self):
        a,b = sync.country_data('de', payload('de'))
        files = sync.render_formats('de', a,b)
        self.assertEqual(len(files), 11)
        self.assertEqual(files['ipv4.cidr'], '192.0.2.0/24\n')
        self.assertEqual(files['ipv6.cidr'], '2001:db8::/32\n')
        self.assertIn('set subnet 192.0.2.0 255.255.255.0', files['ipv4.conf'])
        self.assertIn('config firewall addrgrp6', files['ipv6.conf'])
        self.assertIn('set ip6 2001:db8::/32', files['ipv6.conf'])
        self.assertIn('define de_ipv6', files['ipv6.nft'])
        self.assertIn('family inet6', files['ipv6.ipset'])
        self.assertIn('list="de_ipv4"', files['ipv4.rsc'])
        self.assertEqual(json.loads(files['country.json'])['ipv6'], ['2001:db8::/32'])

    def test_empty_formats_safe(self):
        a,b = sync.country_data('de', payload('de', v6=[]))
        files = sync.render_formats('de', a,b)
        self.assertEqual(files['ipv6.cidr'], '')
        for ext in ('rsc', 'conf', 'nft', 'ipset'):
            self.assertTrue(all(x.startswith('#') for x in files[f'ipv6.{ext}'].splitlines()))

    def test_all_build_legacy_alias(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            def fake(code):
                a,b = sync.country_data(code, payload(code))
                return code, sync.render(code,a,b), len(a),len(b), sync.render_formats(code,a,b)
            with patch('sync.fetch', return_value=''), patch('sync.discover', return_value=['de', 'ir']), patch('sync.download', side_effect=fake):
                sync.sync_all(root, 2)
            self.assertEqual((root/'list.rsc').read_bytes(), (root/'countries/IR/list.rsc').read_bytes())
            self.assertEqual(set(json.loads((root/'countries/index.json').read_text())['countries']), {'DE','IR'})


if __name__ == '__main__':
    unittest.main()
