# Atuin command history for Zsh
# Dorothy's interactive loader already guarantees an interactive shell before
# sourcing this, so the ZLE option check is redundant and would skip Atuin in
# contexts (SSH/tmux init) where ZLE reports off too early.
#
# Atuin is reached with Ctrl-R only. Up-arrow stays native zsh history, so it
# sees ~/.zsh_history and not Atuin's synced database. Atuin owned up-arrow from
# 2026-10-07 to 2026-11-18; --disable-up-arrow restores the split.
if command -v atuin > /dev/null 2>&1; then
    eval "$(atuin init zsh --disable-up-arrow)"
fi
