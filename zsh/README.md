# zsh

使用 [zinit](https://github.com/zdharma-continuum/zinit) 作为插件管理器，按序号加载配置片段。

## 文件结构

```
zshrc                → ~/.zshrc（仅 source ~/.zsh/*.zsh）
p10k                 → ~/.p10k.zsh（普通用户主题，lean 风格）
p10k-root            → ~/.p10k.zsh（root 用户主题，classic 风格）
zsh/*.zsh            → ~/.zsh/（分段配置，按序号加载）
```

### 配置片段说明

| 文件 | 说明 |
|---|---|
| `10_basic.zsh` | Shell 基础设置（locale、history、setopt、bindkey） |
| `15_path.zsh` | PATH 公共约定（通用工具目录，`typeset -U` 去重） |
| `20_zinit.zsh` | zinit 插件管理器安装及加载 |
| `30_plugins.zsh` | 插件加载及配置（autosuggest、p10k 等） |
| `40_fzf.zsh` | fzf 快捷键、补全及 fzf-tab |
| `50_alias.zsh` | 通用别名 |
| `50_kitty.zsh` | Kitty 终端 ssh 别名 |
| `50_gitalias.zsh` | Git 相关别名 |
| `50_proxy.zsh` | 代理开关（`vpnon` / `vpnoff` / `vpntest`），地址读 `PROXY_SERVER` |
| `80_complete.zsh` | 补全设置（包含 Bun 自带补全） |

## PATH

职责划分：

- **`15_path.zsh`（公共约定）** — 跨机器通用的工具目录（`~/.local/bin`、bun/go/cargo/deno、asdf/mise/volta、Homebrew、Nix、Flatpak），只收录**实际存在**的
- **`~/.zshenv`（本机覆盖）** — 机器专属路径，dotfiles 不感知

核心语法是 zsh 内置的「有序去重集合」：

```zsh
typeset -U path     # path 数组唯一化，且与 PATH 自动同步
```

- 重复项只保留第一次出现的位置
- 只前置「还不在 `path` 里」的目录，所以重复 source 幂等，也不会把 zshenv 里加的机器专属目录挤到后面
- 不需要也不应该再写 `export PATH="$HOME/xxx/bin:$PATH"`

本仓库**不覆盖 `~/.zshenv`**。机器专属的少量覆盖写在自己的 zshenv 里：

```zsh
# 公共约定
[[ -f ~/.zsh/15_path.zsh ]] && source ~/.zsh/15_path.zsh
# 本机专属
path=(/opt/xxx/bin $path)
```

不依赖 dotfiles 部署时，把通用部分内联进 zshenv 即可：

```zsh
typeset -U path
path=(
    "$HOME/.local/bin"
    "$HOME/.bun/bin"
    "$HOME/go/bin"
    "$HOME/.cargo/bin"
    "$HOME/.local/share/pnpm/bin"
    $path
)
```

`15_path.zsh` 保持幂等，与 zshenv 里的写法重复也无副作用。

## 插件

| 插件 | 说明 |
|---|---|
| `zsh-users/zsh-syntax-highlighting` | 命令行语法高亮 |
| `romkatv/powerlevel10k` | 主题 |
| `zsh-users/zsh-autosuggestions` | 根据历史记录提示命令 |
| `zsh-users/zsh-completions` | 额外补全定义 |
| `agkozak/zsh-z` | 根据历史 cd 记录智能跳转目录（`z --help`） |
| docker 补全 | 来自 docker CLI 仓库的补全脚本 |

## 特色功能

- **p10k configure** — 重新配置 powerlevel10k 主题样式
- **自动建议补全** — `Ctrl-f` 或 `→` 补全一个单词，`Ctrl-e` 补全整行
- **z** — 根据历史记录快速跳转目录，见 `z --help`
- **Shift-Tab** — 反向补全（上一个候选项）
- **代理开关** — `vpnon` / `vpnoff` / `vpntest`；代理地址 `PROXY_SERVER` 只在本机 `~/.zshenv` 定义（兼容旧名 `PROXY_SERVE`），未设置时 `vpnon` 会报错提示
- **zshenv 约定写在 `zshrc` 头部注释** — PATH 与代理地址等本机信息只在 `~/.zshenv` 维护，避免 dotfiles 更新时被覆盖
- **gitlog** — 图形化 `git log` 输出
- **vim → nvim** — 如已安装 neovim，自动将 `vim` 别名到 `nvim`

## 安装后

```bash
. ~/.zshrc
zinit update
```
