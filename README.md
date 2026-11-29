# marktoso-dictionary

A small Hunspell dictionary of technical terms, for use with [Vale](https://vale.sh)
alongside the stock `en_US-web` dictionary.

## Files

- `marktoso.dic`: the word list. **Line 1 is the number of entries** and must match.
- `marktoso.aff`: affix rules, an unmodified copy of `en_US-web.aff`.
- `check.sh`: checks the entry count, duplicates and line endings.

## Flags

| Entry          | Accepts                                   |
| -------------- | ----------------------------------------- |
| `homelab`      | homelab, Homelab, HOMELAB                 |
| `Technitium/M` | Technitium, Technitium's                  |
| `VM/S`         | VM, VMs                                   |
| `ISP/MS`       | ISP, ISPs, ISP's                          |

A lowercase entry also accepts Capitalized and ALL-CAPS forms. Mixed case
(`IPsec`, `macOS`) must be listed exactly. Irregular plurals (`DNSes`) are listed literally.

## Adding a word

1. Add the entry on its own line (keep the list sorted).
2. Update the count on line 1.
3. Run `sh check.sh`.

## Using with Vale

```yaml
# styles/<YourStyle>/Spelling.yml
extends: spelling
dicpath: assets/dictionaries
dictionaries:
  - en_US-web
  - marktoso/marktoso   # this repo as a submodule at assets/dictionaries/marktoso
```

## License

`marktoso.aff` is derived from SCOWL / `dictionary-en`. See `LICENSE-SCOWL`.
