# ==========================================
# 0. 基础环境
# ==========================================
typeset -U path PATH

export EDITOR="nvim"
export VISUAL="$EDITOR"

if [[ -z "${HOMEBREW_PREFIX:-}" ]]; then
  if [[ -d /opt/homebrew ]]; then
    export HOMEBREW_PREFIX="/opt/homebrew"
  elif [[ -d /usr/local/Homebrew ]]; then
    export HOMEBREW_PREFIX="/usr/local"
  fi
fi

# 历史记录优化
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# ==========================================
# 1. 开发环境变量
# ==========================================
export GOPATH="$HOME/Developer"
export GOPRIVATE=gitlab.com,github.com/qmessenger,github.com/appootb,github.com/snelc,github.com/trysths,github.com/richi-tech,github.com/rottor-dev
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$GOPATH/bin:$HOME/.pub-cache/bin:$HOME/.local/bin:$PATH"

# ==========================================
# 2. Antidote 插件管理
# ==========================================
if [[ -n "${HOMEBREW_PREFIX:-}" ]]; then
  ANTIDOTE_PATH="$HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh"
  if [[ -f "$ANTIDOTE_PATH" ]]; then
    source "$ANTIDOTE_PATH"
    antidote load
  fi
fi

# 强制启用 Emacs 键位（避免 EDITOR=nvim 触发 vi 模式导致 Ctrl+B/F 失效）
bindkey -e

# ==========================================
# 3. 现代 CLI 工具替换
# ==========================================
alias vim="nvim"

if command -v eza >/dev/null 2>&1; then
  # Use --icons=auto (not bare --icons): newer eza treats --icons as
  # --icons[=WHEN], so `ls /path` would otherwise steal /path as WHEN.
  alias ls="eza --icons=auto"
  alias ll="eza -lh --icons=auto --group-directories-first"
  alias la="eza -lah --icons=auto --group-directories-first"
fi

if command -v bat >/dev/null 2>&1; then
  alias cat="bat"
fi

# ==========================================
# 4. 高频工作流
# ==========================================
alias gst="git status -sb"
alias gco="git checkout"
alias gcm="git commit -m"
alias dart="fvm dart"
alias flutter="fvm flutter"
alias fjbuild="fvm dart run build_runner build --delete-conflicting-outputs"
alias fjwatch="fvm dart run build_runner watch --delete-conflicting-outputs"

ENV_CACHE="$HOME/.env"
if [[ -f "$ENV_CACHE" || -p "$ENV_CACHE" ]]; then
  set -a
  source "$ENV_CACHE"
  set +a
fi

if [[ -n "${HOMEBREW_PREFIX:-}" ]] && [[ -d "$HOMEBREW_PREFIX/opt/luajit" ]]; then
  export LUAJIT_DIR="$HOMEBREW_PREFIX/opt/luajit"
fi

# ==========================================
# 5. Starship 提示符
# ==========================================
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# ==========================================
# 6. zoxide (须在最后初始化，确保其 hook 最后注册)
# ==========================================
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
  alias cd="z"
fi
