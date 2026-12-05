# 公共 PATH 约定：跨机器通用的工具目录，只收录实际存在的。
#
# 定位：这里放「大家约定俗成、几乎所有机器都适用」的目录。
# 机器专属的路径（某个 /opt/xxx、公司内网工具链等）不要写在这里，
# 放到 ~/.zshenv 里做少量覆盖——dotfiles 不感知本机差异。
#
# typeset -U 让 path 成为「有序去重集合」：重复项只保留第一次出现的下标。
# 注意 path 与 PATH 绑定，无需再 export PATH。
typeset -U path

# 按想要的最终顺序书写（越靠前优先级越高）
_path_candidates=(
	# --- 用户级工具 ---
	"$HOME/.local/bin"
	"$HOME/bin"
	"$HOME/.bun/bin"
	"$HOME/go/bin"
	"$HOME/.cargo/bin"
	"$HOME/.deno/bin"
	"$HOME/.local/share/pnpm/bin"
	"$HOME/.npm-global/bin"

	# --- 版本管理器 ---
	"${ASDF_DATA_DIR:-$HOME/.asdf}/shims"
	"${MISE_DATA_DIR:-$HOME/.local/share/mise}/shims"
	"$HOME/.volta/bin"
	"$HOME/.sdkman/candidates/java/current/bin"

	# --- Homebrew（Apple Silicon / Intel / Linux）---
	/opt/homebrew/bin
	/opt/homebrew/sbin
	/home/linuxbrew/.linuxbrew/bin
	/home/linuxbrew/.linuxbrew/sbin
	"$HOME/.linuxbrew/bin"

	# --- Nix ---
	"$HOME/.nix-profile/bin"
	/nix/var/nix/profiles/default/bin
	/run/current-system/sw/bin

	# --- Flatpak（用户级导出，系统级一般已在 /etc/profile 里）---
	"$HOME/.local/share/flatpak/exports/bin"
)

# 只把「还没在 path 里」的目录前置：
# zshenv（每次启动都会执行）和 zshrc 都会 source 本文件，
# 若每次都无条件前置，会把 zshenv 里后来加的机器专属目录挤到后面，
# 导致多个 shell 之间的顺序不一致。
_path_dirs=()
for _dir in "${_path_candidates[@]}"; do
	[[ -d $_dir ]] || continue
	(( ${path[(Ie)$_dir]} )) && continue
	_path_dirs+=("$_dir")
done

path=("${_path_dirs[@]}" "${path[@]}")

unset _path_candidates _path_dirs _dir
