# 🌐 NetAtlas Country IP Lists — IPv4 & IPv6

![NetAtlas — Global IP & ASN Atlas](docs/netatlas-hero-banner.jpg)

[![Download Portal](https://img.shields.io/badge/Download-All%20countries-089f94?style=for-the-badge)](https://mahdintm.github.io/netatlas-country-ip-lists/)
[![Source](https://img.shields.io/badge/Data%20source-NetAtlas-0c8b9b?style=for-the-badge)](https://netatlas.negincloud.com/downloads)
[![NeginCloud](https://img.shields.io/badge/Powered%20by-NeginCloud-15283A?style=for-the-badge)](https://negincloud.com/)
[![Auto update](https://github.com/mahdintm/netatlas-country-ip-lists/actions/workflows/get.yml/badge.svg)](https://github.com/mahdintm/netatlas-country-ip-lists/actions/workflows/get.yml)

**Free country IP ranges for network engineers, firewalls, MikroTik, Linux and automation.** The country catalog and prefixes come from [NetAtlas by NeginCloud](https://netatlas.negincloud.com/downloads), with deterministic exports for all formats available from that source. Countries, territories and special region codes are included as published by NetAtlas.

## ⬇️ Download

**[Open the searchable download portal](https://mahdintm.github.io/netatlas-country-ip-lists/)** — select a country, IP family and format.

Alternatively, browse [all country directories](countries/) or read the [machine-readable manifest](countries/index.json). Each country folder contains:

| Format | IPv4 (Iran example) | IPv6 (Iran example) | Use |
|---|---|---|---|
| CIDR | [ipv4.cidr](countries/IR/ipv4.cidr) | [ipv6.cidr](countries/IR/ipv6.cidr) | Generic firewalls, scripts, ACLs |
| RouterOS | [ipv4.rsc](countries/IR/ipv4.rsc) | [ipv6.rsc](countries/IR/ipv6.rsc) | MikroTik |
| FortiOS | [ipv4.conf](countries/IR/ipv4.conf) | [ipv6.conf](countries/IR/ipv6.conf) | FortiGate address objects and groups |
| nftables | [ipv4.nft](countries/IR/ipv4.nft) | [ipv6.nft](countries/IR/ipv6.nft) | Linux set definitions |
| ipset | [ipv4.ipset](countries/IR/ipv4.ipset) | [ipv6.ipset](countries/IR/ipv6.ipset) | Linux iptables/ip6tables sets |
| JSON | [country.json](countries/IR/country.json) | Same file | IPv4 + IPv6, programmatic access |
| RouterOS combined | [list.rsc](countries/IR/list.rsc) | Same file | Both families; legacy list names |

Replace IR with the desired uppercase country code, e.g. [DE](countries/DE/), [US](countries/US/), [GB](countries/GB/), [TR](countries/TR/), [FR](countries/FR/). Original data and download options are also available directly from [NetAtlas](https://netatlas.negincloud.com/downloads).

## 🔧 Examples

Raw CIDR download for Germany:

```bash
curl -fL https://raw.githubusercontent.com/mahdintm/netatlas-country-ip-lists/main/countries/DE/ipv4.cidr -o de-ipv4.cidr
```

MikroTik (legacy Iran file — list name Iran in both families):

```routeros
/tool fetch url="https://raw.githubusercontent.com/mahdintm/netatlas-country-ip-lists/main/list.rsc" dst-path="Iran.rsc"
/import file-name="Iran.rsc"
/file remove "Iran.rsc"
```

RouterOS combined country files preserve existing uppercase country list names (Iran for IR); separate files use names such as de_ipv4 and de_ipv6. RouterOS imports replace the named list; inspect and back up the router first.

For Linux, ipset exports are additive (not an exact replacement of an existing set); review old entries and manage replacement explicitly. nftables exports define variables, not firewall rules. FortiOS scripts create/update address objects and a group; hardware, software versions and object/group size limits vary. Test all vendor exports in a lab before production. An empty address family has an empty CIDR file and comment-only CLI files, never a destructive removal.

## ♻️ Automated synchronization

The workflow checks NetAtlas every 15 minutes (GitHub Actions scheduling is best effort), on generator changes, or by manual dispatch. It discovers all available country codes, validates each JSON source and CIDR prefix, exports all file formats, and commits only when content actually changes. Automated data commits identify Mahdi Nemati as the project maintainer/author identity and GitHub Actions as the automated committer; these are not manual edits. If a download or validation fails, the last committed dataset remains intact. GitHub Pages serves the same generated snapshot.

```bash
bash get.sh --country DE   # Single combined RouterOS output
bash get.sh --all          # All countries, all formats
python3 -m unittest discover -s tests -v
python3 build_site.py      # Static download portal in _site/
```

No external Python libraries required. Generated files normalize addresses and do not copy volatile source timestamps; CIDR files intentionally contain only prefixes. The manifest and JSON files link back to NetAtlas. The data describes network allocations, not guaranteed physical geography.

## Source and credits

![NetAtlas Daily Auto-Sync Architecture](docs/netatlas-architecture-flow.jpg)

- [NetAtlas official download catalog](https://netatlas.negincloud.com/downloads)
- [NetAtlas Iran IP ranges for MikroTik (فارسی)](https://netatlas.negincloud.com/fa/downloads/ir)
- [Global ASN & BGP Lookup (123,000+ ASNs)](https://netatlas.negincloud.com/asn-lookup)
- [IP Address Lookup](https://netatlas.negincloud.com/lookup) · [What Is My IP](https://netatlas.negincloud.com/my-ip)
- [NeginCloud (AS218724)](https://netatlas.negincloud.com/lookup/as/218724) · [negincloud.com](https://negincloud.com/)
- [Maintainer](https://github.com/mahdintm)

## 🇮🇷 راهنمای فارسی (دانلود رنج آی‌پی ایران برای میکروتیک، فورتی‌گیت و لینوکس)

تمام لیست‌های این ریپو هر روز به‌صورت خودکار از سرویس رایگان **[نت‌اطلس (NetAtlas)](https://netatlas.negincloud.com/fa)** همگام‌سازی می‌شوند (داده مستقیم از RIPE NCC، APNIC، ARIN، AFRINIC و LACNIC):

- **[دانلود رنج آی‌پی ایران برای میکروتیک (RouterOS / FortiGate / ipset / nftables)](https://netatlas.negincloud.com/fa/downloads/ir)**
- **[فهرست کامل شبکه‌های ایران (۸۶۳ شماره AS)](https://netatlas.negincloud.com/fa/asn-lookup/ir/1)**
- **[ابزار جستجوی آی‌پی و شماره AS (بیش از ۱۲۳ هزار شبکه)](https://netatlas.negincloud.com/fa/asn-lookup)**
- **[پروفایل شبکه نگین‌کلاد — AS218724](https://netatlas.negincloud.com/fa/lookup/as/218724)**
- **[آی‌پی من چیست؟](https://netatlas.negincloud.com/fa/my-ip)**

Formerly Get-IP-Iran; the original root list.rsc continues to provide Iran's combined RouterOS list.
