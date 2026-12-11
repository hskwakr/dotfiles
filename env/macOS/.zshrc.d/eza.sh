if type brew &>/dev/null; then
    if ! [[ "$FPATH" =~ "$(brew --prefix)/share/zsh/site-functions" ]]; then
        FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"
        autoload -Uz compinit
        compinit
    fi
fi

# eza は stdin が端末でないと stdin からファイル名を読み、空を返すか止まる（v0.23.5）。
# Claude Code の Bash は stdin が端末でないので、そこでは素の ls を使う
if type eza &>/dev/null && [[ -z "$CLAUDECODE" ]]; then
    alias ls="eza"
    alias ll="eza -l"
    alias la="eza -la"
    alias lt="eza --tree"
    alias lg="eza -l --git"

    alias lsa="eza -a"
    alias lla="eza -la"
    alias llt="eza -T"
    alias llm="eza -l --sort=modified"
    alias lld="eza -ld */"
fi
