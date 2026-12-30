# Emil-02 Homebrew tap

[![Test formulae](https://github.com/Emil-02/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/Emil-02/homebrew-tap/actions/workflows/test.yml)

Homebrew formulae for the command-line tools in [amboyy-tools](https://github.com/Emil-02/amboyy-tools). Works on macOS and Linux (Intel and ARM).

```sh
brew install emil-02/tap/jaga
```

Or tap once and install by name:

```sh
brew tap emil-02/tap
brew install jaga cekdulu sensor envboy netboy skill-spruce
```

| Formula | What it does |
|---|---|
| [`jaga`](https://github.com/Emil-02/jaga) | Check a repo for secrets, personal data, and health issues before deploy. Installs `jaga`, `jaga-diff`, and `jaga-mcp`. |
| [`cekdulu`](https://github.com/Emil-02/cekdulu) | Check links, APKs, phone numbers, and bank accounts for scam signs. |
| [`sensor`](https://github.com/Emil-02/sensor) | Mask Indonesian personal data (NIK, KK, NPWP, phone, bank account) in text, logs, and images. |
| [`envboy`](https://github.com/Emil-02/envboy) | Back up, restore, and guard `.env` files across repos in one encrypted vault. |
| [`netboy`](https://github.com/Emil-02/netboy) | Zero-dependency network reconnaissance and security audit. |
| [`skill-spruce`](https://github.com/Emil-02/skill-spruce) | Audit the quality of Agent Skills (`SKILL.md`) for AI coding agents. |

`gh-spruce` is a GitHub CLI extension, so install it with `gh extension install Emil-02/gh-spruce` instead.

## How the formulae are maintained

The formulae are generated from each tool's latest GitHub release (`*_<os>_<arch>.tar.gz` archives plus `checksums.txt`):

- [`tools.json`](tools.json) lists the tools.
- [`scripts/update_formulae.py`](scripts/update_formulae.py) writes `Formula/*.rb`.
- The [update workflow](.github/workflows/update.yml) runs daily, installs and tests any formula that changed, then commits it.
- The [test workflow](.github/workflows/test.yml) installs every formula on Linux x86_64, Linux ARM64, and macOS ARM64, checks the installed version against the release version in the formula, and runs `brew test`.

To refresh by hand:

```sh
GITHUB_TOKEN=$(gh auth token) python3 scripts/update_formulae.py
scripts/test_formulae.sh   # needs Homebrew
```

## License

[MIT](LICENSE)
