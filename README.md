# homebrew-tap

Official Homebrew Cask tap for notarized macOS desktop apps by [Hooosberg](https://hooosberg.com/).

## Install

```bash
brew tap hooosberg/tap
```

| App | Cask | Minimum macOS | Install |
| --- | --- | --- | --- |
| [LeanTake](https://leantake.hooosberg.com/) | `leantake` | macOS 15 (Sequoia) | `brew install --cask hooosberg/tap/leantake` |
| [NeedleVox](https://needlevox.hooosberg.com/) | `needlevox` | macOS 26 (Tahoe) | `brew install --cask hooosberg/tap/needlevox` |
| [DockTouchBar](https://hooosberg.com/en/apps/docktouchbar) | `docktouchbar` | macOS 13 (Ventura) | `brew install --cask hooosberg/tap/docktouchbar` |
| [Tedcub](https://tedcub.hooosberg.com/) | `tedcub` | macOS 13 (Ventura) | `brew install --cask hooosberg/tap/tedcub` |

## Verify locally before publishing

```bash
brew style --fix Casks/*.rb
```
