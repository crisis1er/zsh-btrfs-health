# ============================================================
# btrfs-health — Oh My Zsh plugin for openSUSE Tumbleweed
# Btrfs health report — usage, qgroups, scrub status, snapshots
# Version: 1.0 — 2026-04-19
# ============================================================

# Remove any residual aliases that would shadow the functions
unalias btrfs-health btrfs-snap-size 2>/dev/null

# ------------------------------------------------------------
# Functions
# ------------------------------------------------------------

# Disk space used by snapshots
function btrfs-snap-size {
    echo "Snapshot disk usage:"
    sudo btrfs qgroup show --sort=rfer / 2>/dev/null || \
        sudo du -sh /.snapshots/*/snapshot 2>/dev/null | sort -h
}

# Full btrfs health report
function btrfs-health {
    local CYAN="\033[36m" RESET="\033[0m"

    echo -e "${CYAN}--- Filesystem usage ---${RESET}"
    sudo btrfs filesystem usage /
    echo ""
    echo -e "${CYAN}--- Device stats (errors) ---${RESET}"
    sudo btrfs device stats /
    echo ""
    echo -e "${CYAN}--- Scrub status ---${RESET}"
    sudo btrfs scrub status /
    echo ""
    echo -e "${CYAN}--- Snapshots ---${RESET}"
    snap-list
}
