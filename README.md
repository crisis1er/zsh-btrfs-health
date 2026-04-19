[![Visitors](https://visitor-badge.laobi.icu/badge?page_id=crisis1er.zsh-btrfs-health)](https://github.com/crisis1er/zsh-btrfs-health)
![Platform](https://img.shields.io/badge/platform-openSUSE%20Tumbleweed-73BA25)
![Shell](https://img.shields.io/badge/shell-zsh%205.9%2B-blue)
![OMZ](https://img.shields.io/badge/Oh%20My%20Zsh-compatible-red)
![License](https://img.shields.io/badge/license-GPL--3.0-blue)
![Version](https://img.shields.io/badge/version-v1.0-orange)

# zsh-btrfs-health

Oh My Zsh plugin for Btrfs health reporting on openSUSE Tumbleweed.

Part of the [zsh-manager](https://github.com/crisis1er/zsh-manager) ecosystem.

---

## Commands

| Command | Description |
|---------|-------------|
| `btrfs-health` | Full Btrfs health report — filesystem usage, device stats, scrub status, snapshot summary |
| `btrfs-snap-size` | Disk space used by Btrfs snapshots in `/.snapshots/` |

---

## Installation

```zsh
git clone https://github.com/crisis1er/zsh-btrfs-health \
  ${ZSH_CUSTOM:-/home/crisis/.oh-my-zsh/custom}/plugins/btrfs-health
```

Add to `plugins=()` in `~/.zshrc`:

```zsh
plugins=(... btrfs-health)
```

Reload:

```zsh
source /home/crisis/.zshrc
```

---

## Requirements

- openSUSE Tumbleweed
- Oh My Zsh
- btrfs-progs
- snapper

---

## License

GPL-3.0 — see [LICENSE](LICENSE)
