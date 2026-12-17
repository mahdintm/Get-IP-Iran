# 🌐 NetAtlas Country IP Lists for MikroTik

[![Source](https://img.shields.io/badge/Data%20source-NetAtlas-0c8b9b?style=for-the-badge)](https://netatlas.negincloud.com/downloads)
[![NeginCloud](https://img.shields.io/badge/Powered%20by-NeginCloud-15283A?style=for-the-badge)](https://negincloud.com/)
[![MikroTik](https://img.shields.io/badge/RouterOS-IPv4%20%2B%20IPv6-334155?style=for-the-badge&logo=mikrotik)](https://mikrotik.com/)
[![Update](https://github.com/mahdintm/Get-IP-Iran/actions/workflows/get.yml/badge.svg)](https://github.com/mahdintm/Get-IP-Iran/actions/workflows/get.yml)

Country-specific RouterOS address lists, synchronized directly from **[NetAtlas](https://netatlas.negincloud.com/downloads)** by **[NeginCloud](https://negincloud.com/)**. The source catalog includes countries, territories and special region codes; coverage is whatever NetAtlas publishes, not a claim that every address belongs to a physical location.

## Download

Every source code is discovered automatically. Each country has its own folder and a combined IPv4/IPv6 RouterOS script:

| Country | List name | RouterOS file | Source |
|---|---|---|---|
| Iran | `Iran` (legacy compatible) | [IR/list.rsc](countries/IR/list.rsc) | [NetAtlas IR](https://netatlas.negincloud.com/downloads/ir) |
| Germany | `DE` | [DE/list.rsc](countries/DE/list.rsc) | [NetAtlas DE](https://netatlas.negincloud.com/downloads/de) |
| United States | `US` | [US/list.rsc](countries/US/list.rsc) | [NetAtlas US](https://netatlas.negincloud.com/downloads/us) |
| United Kingdom | `GB` | [GB/list.rsc](countries/GB/list.rsc) | [NetAtlas GB](https://netatlas.negincloud.com/downloads/gb) |
| Türkiye | `TR` | [TR/list.rsc](countries/TR/list.rsc) | [NetAtlas TR](https://netatlas.negincloud.com/downloads/tr) |

- Browse [all generated country directories](countries/).
- See the [JSON country manifest](countries/index.json) for prefix counts, address-list names and individual source URLs.
- The original [list.rsc](list.rsc) path continues to represent Iran with list name `Iran` on both IP families.

### MikroTik RouterOS example: Iran

```routeros
/tool fetch url="https://raw.githubusercontent.com/mahdintm/Get-IP-Iran/main/list.rsc" dst-path="Iran.rsc"
/import file-name="Iran.rsc"
/file remove "Iran.rsc"
```

### Example: Germany

```routeros
/tool fetch url="https://raw.githubusercontent.com/mahdintm/Get-IP-Iran/main/countries/DE/list.rsc" dst-path="DE.rsc"
/import file-name="DE.rsc"
/file remove "DE.rsc"
```

Replace `DE` with an available uppercase code. **Review and test scripts in a lab before importing on a production router.** Each script replaces the entries in its named address list for each nonempty family. An empty family emits only a comment and never issues a remove command. RouterOS imports are not transactional; an interrupted import can leave a partly updated list.

## Automation

GitHub Actions runs every 15 minutes (best-effort GitHub scheduling), on a generator update to `main`, or manually. Each run discovers codes from NetAtlas, downloads the per-country JSON, validates schema and CIDR prefixes, and generates deterministic files. All downloads must pass before any generated file is published. A failed run leaves the last committed lists intact. No commit is created if the generated content is unchanged.

The source snapshot timestamps are deliberately not copied into generated files, so an unchanged dataset does not cause artificial commits. Each file identifies its NetAtlas source URL.

## Local usage

Requires Python 3 and Bash; no third-party packages.

```bash
# Validate and show a single country without modifying files
bash get.sh --country DE

# Sync all countries to the repository (updates generated files)
bash get.sh --all

# Run offline tests
python3 -m unittest discover -s tests -v
```

For data provenance or original CIDR, RouterOS, FortiOS, nftables and ipset downloads, visit **[netatlas.negincloud.com/downloads](https://netatlas.negincloud.com/downloads)**.

Maintained by [Mahdi Nemati](https://github.com/mahdintm). Data source: NetAtlas / NeginCloud.
