# kitty ssh 别名：仅在本地 kitty 会话中启用
# 注意：ssh 会把 TERM=xterm-kitty 带到远端，所以不能用 $TERM 作为唯一判据。
_is_local_kitty() {
    # 远程会话（ssh 进本机）一律不启用
    [[ -n "$SSH_CONNECTION" || -n "$SSH_CLIENT" || -n "$SSH_TTY" ]] && return 1
    # kitty 自己设置的环境变量，sshd 不会转发到远端
    [[ -n "$KITTY_WINDOW_ID" ]] && return 0
    # 兜底：sudo/su 清掉环境变量时仍能识别
    [[ "$TERM" == *kitty* ]]
}

if _is_local_kitty && command -v kitty >/dev/null 2>&1; then
    alias ssh='kitty +kitten ssh'
fi
unset -f _is_local_kitty
