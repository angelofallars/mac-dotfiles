HISTSIZE=1000000000
SAVEHIST=1000000000

# Color stuff
alias ls='eza -x          --icons --git --group-directories-first'
alias la='eza -a -x -F  --icons --git --group-directories-first --no-user --sort=newest'
alias ll='eza -lah -x      --icons --git --group-directories-first --no-user --sort=newest'
alias lst='eza -x --tree   --icons --git --group-directories-first --git-ignore --sort=newest'
alias cat='bat'
alias grep='grep --color=auto'

# Convenient Git aliases
alias gi="git"
alias gin="git init"
gincd() {
    git init "$1" && cd "$1"
}

alias gcl="git clone"

alias ga="git add"
alias gau="git add --update"

alias gm="git commit"

alias gps="git push"
alias gpo="git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"
alias gpu="git push --set-upstream"
alias gpf="git push --force"
alias gpot="git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD) --tags"
alias gpst="git push --tags"

alias gpl="git pull"
alias gplo="git pull --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"
alias gplu="git pull --set-upstream"

# alias gaming
alias gmps="git commit && git push"
alias gmpo="git commit && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"

alias gma="git commit --amend"
alias gmaps="git commit --amend && git push"
alias gmapo="git commit --amend && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"

# The right man in the wrong place can make all the difference in the world.
alias gman="git commit --amend --no-edit"
alias gmanps="git commit --amend --no-edit && git push"
alias gmanpo="git commit --amend --no-edit && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"
alias gmanpo="git commit --amend --no-edit && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD) --force"

gam() {
    git add "$@" && git commit
}
gama() {
    git add "$@" && git commit --amend
}
gaman() {
    git add "$@" && git commit --amend --no-edit
}
gampo() {
    git add "$@" && git commit && git push --set-upstream origin $(git rev-parse --abbrev-ref HEAD)
}

alias ga.="git add ."
alias ga.m="git add . && git commit"
alias ga.ma="git add . && git commit --amend"
alias ga.man="git add . && git commit --amend --no-edit"
alias ga.mps="git add . && git commit && git push"
alias ga.mpo="git add . && git commit && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"

alias ga..="git add .."
alias ga..m="git add .. && git commit"
alias ga..ma="git add .. && git commit --amend"
alias ga..man="git add .. && git commit --amend --no-edit"
alias ga..mps="git add .. && git commit && git push"
alias ga..mpo="git add .. && git commit && git push --set-upstream origin \$(git rev-parse --abbrev-ref HEAD)"

alias gar='git add "$(git rev-parse --show-toplevel)/"'
alias garm='git add "$(git rev-parse --show-toplevel)/" && git commit'
alias garma='git add "$(git rev-parse --show-toplevel)/" && git commit --amend'
alias garman='git add "$(git rev-parse --show-toplevel)/" && git commit --amend --no-edit'
alias garmps='git add "$(git rev-parse --show-toplevel)/" && git commit && git push'
alias garmpo='git add "$(git rev-parse --show-toplevel)/" && git commit && git push --set-upstream origin $(git rev-parse --abbrev-ref HEAD)'

alias gau='git add -u'
alias gaum='git add -u && git commit'
alias gauma='git add -u && git commit --amend'
alias gauman='git add -u && git commit --amend --no-edit'
alias gaumps='git add -u && git commit && git push'
alias gaumpo='git add -u && git commit && git push --set-upstream origin $(git rev-parse --abbrev-ref HEAD)'

alias cido="git commit --allow-empty -m 'ci: Trigger Build' && git push"

alias gs="git status"

alias gl="git log"
alias glm="git log main"
alias glo="git log --oneline"
alias gla="git log --all"
alias glao="git log --all --oneline"
alias gls="git log -n 1"
alias glg="git log --graph"
alias glog="git log --oneline --graph"
alias gloga="git log --oneline --graph --all"

alias grl="git reflog"

alias grs="git restore"
alias grss="git restore --staged"

alias grs.="git restore ."
alias grss.="git restore --staged ."

alias grsr='git restore "$(git rev-parse --show-toplevel)/"'
alias grssr='git restore --staged "$(git rev-parse --show-toplevel)/"'

alias grsm="git restore --source=main"

alias gd="git diff"
alias gds="git diff --staged"
alias gdm="git diff main || git diff master"
alias gd1="git diff HEAD~1"
alias gd2="git diff HEAD~2"
alias gd3="git diff HEAD~3"
alias gd4="git diff HEAD~4"
alias gd5="git diff HEAD~5"

alias gas="git stash"
alias gasl="git stash list"
gasa() {
    if [[ -n "$1" ]]; then
        git stash apply stash@{"$1"}
    else
        git stash apply
    fi
}
gasp() {
    if [[ -n "$1" ]]; then
        git stash pop stash@{"$1"}
    else
        git stash pop
    fi
}
gasd() {
    if [[ -n "$1" ]]; then
        git stash drop stash@{"$1"}
    else
        git stash drop
    fi
}
gass() {
    if [[ -n "$1" ]]; then
        git stash show stash@{"$1"}
    else
        git stash show
    fi
}
gasm() {
  local tmpfile=$(mktemp /tmp/gasmmsg.XXXXXX)
  nvim "$tmpfile"
  local msg
  msg=$(<"$tmpfile")
  rm -f "$tmpfile"
  if [[ -n "$msg" ]]; then
    git stash -m "$msg"
  else
    echo "No stash message provided. Aborting."
  fi
}

alias gmr="git merge"
alias gmrm="git merge main"
alias gmrom="git fetch origin && git merge origin/main"

alias grb="git rebase"
alias grbm="git rebase main"
alias grbom="git fetch origin && git rebase origin/main"
grib() {
    if [[ -n "$1" ]]; then
        git rebase -i HEAD~"$1"
    else
        git rebase -i --root
    fi
}
alias grbc="git rebase --continue"
alias grba="git rebase --abort"


alias gmv="git mv"

alias grm="git rm"
alias grmc="git rm --cached"

alias grp="git cherry-pick"
alias grpa="git cherry-pick --abort"

alias gf="git fetch"
alias gfo="git fetch origin"
alias gfom="git fetch origin main"

alias gr="git remote"
alias grv="git remote --verbose"
alias gra="git remote add"
alias grao="git remote add origin"
alias grso="git remote set-url origin"

alias gb="git branch"
alias gbr="git branch --remote"
alias gbd="git branch --delete"
alias gbdf="git branch --delete --force"
alias gbm="git branch -m"

alias gw="git switch"
alias gwm="git switch main || git switch master"
alias gwn="git switch -c"
alias gwd="git switch --detach"

alias gc="git checkout"
alias gcm="git checkout main"
alias gcb="git checkout -b"
alias gco="git checkout --ours"
alias gct="git checkout --theirs"

alias gbl="git blame"

alias gcn="git config"

alias grr="git revert"

alias grt="git reset"
alias grts="git reset --soft"
alias grth="git reset --hard"

alias ghe="git help"

alias gpr="gh pr view --web"
alias gph="gh pr checkout"
alias gbr="gh browse"

alias gcf="git cat-file -p"

alias gib="git bisect"
alias gibs="git bisect start"
alias gibo="git bisect good"
alias giba="git bisect bad"
alias gibr="git bisect reset"
alias gibru="git bisect run"
alias gibl="git bisect log"

alias gwe="git worktree"
alias gwel="git worktree list"
alias gwea="git worktree add"
alias gwer="git worktree remove"
alias gwep="git worktree prune"

alias gt="git tag"
alias gtd="git tag -d"
gtn() {
  local tmpfile=$(mktemp /tmp/gtmmsg.XXXXXX)
  nvim "$tmpfile"
  local content
  content=$(<"$tmpfile")
  rm -f "$tmpfile"
  if [[ -n "$content" ]]; then
    local tag_name=$(echo "$content" | sed -n '1p')
    local tag_message=$(echo "$content" | sed -n '2p')
    if [[ -n "$tag_name" && -n "$tag_message" ]]; then
      git tag -a "$tag_name" -m "$tag_message"
    else
      echo "Both tag name (first line) and tag message (second line) are required. Aborting."
    fi
  else
    echo "No content provided. Aborting."
  fi
}

alias ignore='git update-index --assume-unchanged'
alias unignore='git update-index --no-assume-unchanged'

alias t='task'
alias ta='task add'
alias tc='task context'
alias tcn='task context none'
alias tas='task +ACTIVE stop'
alias tls='task +LATEST start'

alias xd='cd "$(git rev-parse --show-toplevel 2>/dev/null || echo .)"'

alias cp="cp -iv"
alias rms="/bin/rm"
alias mv="mv -iv"

alias ssh='TERM=xterm-256color ssh'
alias v='fzf --height 15 | xargs nvim'
alias vi='nvim'
alias vim='nvim -u NORC'

alias tf="terraform"

loadenv() {
    set -o allexport; source "$1"; set +o allexport
}

toc() {
    local file="$1"
    mkdir -p -- "$(dirname -- "$file")" &&
    touch -- "$file"
}

ring () {
    $@
    echo -e '\a'
}

# Edit my config files
edit () {

    case $1 in

        "zsh")     nvim ~/.config/zshrc && \
                   source ~/.zshrc ;;
       "tmux")     nvim ~/.config/tmux.conf && \
                   tmux source-file ~/.tmux.conf ;;
   "neofetch")     nvim ~/.config/neofetch/config.conf ;;
     "neovim")     nvim ~/.config/nvim/init.lua ;;
       "nvim")     nvim ~/.config/nvim/init.lua ;;
    "ghostty")     nvim ~/.config/ghostty/config ;;
   "starship")     nvim ~/.config/starship.toml ;;
        "git")     nvim ~/.config/gitconfig ;;
  "aerospace")     nvim ~/.config/aerospace.toml ;;
       "cava")     nvim ~/.config/cava/config ;;
   "opencode")     nvim ~/.config/opencode/opencode.json ;;

    *)            echo "Can't find dotfile '$1'" ;;

    esac
}

export GIT_EDITOR="nvim"
export PATH=/Users/angelo-f/.local/bin:$PATH

# Usage: grab <username>:<branch>
grab() {
  if [ $# -ne 1 ] || [[ ! "$1" =~ ^[^:]+:[^:]+$ ]]; then
    echo "Usage: grab <username>:<branch>"
    return 1
  fi

  local user="${1%%:*}"
  local branch="${1#*:}"

  # Get the repository name from the 'origin' remote
  local origin_url
  origin_url=$(git remote get-url origin 2>/dev/null)
  if [ -z "$origin_url" ]; then
    echo "Error: Not a git repository or no 'origin' remote."
    return 1
  fi

  # Extract the repository name from the SSH URL (assume only SSH is used)
  # Example: git@github.com:owner/repo.git
  local repo
  repo=$(echo "$origin_url" | sed -n 's#git@github\.com:[^/]*/\([^\.]*\)\.git#\1#p')
  if [ -z "$repo" ]; then
    echo "Error: Could not parse repository name from origin URL ($origin_url)"
    return 1
  fi

  # Add the remote if it doesn't exist, using SSH
  if ! git remote | grep -q "^$user\$"; then
    git remote add "$user" "git@github.com:$user/$repo.git"
  fi

  # Fetch the user's branch
  git fetch "$user" "$branch"

  # Switch to the remote branch directly (detached HEAD)
  git switch --detach "$user/$branch"
}

fq() {
    fly proxy 5432 -a $1 &
    pid=$!
    sleep 5s
    psql postgres://postgres:postgres@localhost:5432/$2
    kill $pid
}
alias fl="fly logs -a"
alias fh="fly ssh console -C 'sh -c \"dlv attach \$\(pidof core\)\"' --pty -a"

export EZA_COLORS="di=34"

PATH="/opt/homebrew/opt/make/libexec/gnubin:$PATH"
PATH="/opt/homebrew/opt/gnu-sed/libexec/gnubin:$PATH"
# PATH="/opt/homebrew/opt/cocoapods/bin:$PATH"
PATH="/opt/homebrew/opt/xcodes/bin/:$PATH"

eval "$(brew shellenv)"

# source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

FPATH="$HOME/.docker/completions:$FPATH"

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

autoload -U +X compinit && compinit
# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

# Plugins {{{
zinit ice wait lucid
zinit light Aloxaf/fzf-tab
zinit ice wait lucid
zinit light Freed-Wu/fzf-tab-source

zinit light zsh-users/zsh-autosuggestions
zinit ice wait lucid
zinit light z-shell/F-Sy-H

zinit ice wait lucid
zinit light zsh-users/zsh-completions
zinit ice wait lucid
zinit light zsh-users/zsh-syntax-highlighting
zinit ice wait lucid
# }}}


# PATH="~/software/fzf-zsh-plugin/bin:$PATH"
# source ~/software/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh

eval "$(mise activate zsh)"

eval "$(starship init zsh)"

# without this, commands starting with `man` are slow
unset 'FAST_HIGHLIGHT[chroma-whatis]' 'FAST_HIGHLIGHT[chroma-man]'

# Auto-completion
# ---------------
[[ $- == *i* ]] && source "/opt/homebrew/opt/fzf/shell/completion.zsh" 2> /dev/null

# Key bindings
# ------------
source "/opt/homebrew/opt/fzf/shell/key-bindings.zsh"

export FZF_DEFAULT_OPTS=" \
--color=fg:#CDD6F4,header:#F38BA8,info:#fab387,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#89b4fa,hl+:#F38BA8 \
--color=bg+:#313244 \
--color=border:#45475a,label:#CDD6F4 \
--color=pointer:#fab387 \
\
--border=none \
--prompt=' '   \
--pointer='' \
--scrollbar='' \
--gutter=' ' \
--layout=reverse \
--ansi \
--cycle \
--tiebreak='begin,index' \
--height=16 \
\
--scheme='path' \
--no-mouse \
--padding 0,0,0,0 \
--margin 0 \
"

# fzf-tab {{{
zstyle ':fzf-tab:complete:*' fzf-min-height 15
# disable sort when completing `git checkout`
zstyle ':completion:*:git-checkout:*' sort false
# set descriptions format to enable group support
zstyle ':completion:*:descriptions' format '[%d]'
# set list-colors to enable filename colorizing
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
# preview directory's content with eza when completing cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons --sort=newest $realpath'
# switch group using `,` and `.`
zstyle ':fzf-tab:*' switch-group ',' '.'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons --sort=newest $realpath'
zstyle ':fzf-tab:complete:eza:*' fzf-preview 'eza -1 --color=always --icons --sort=newest $realpath'
zstyle ':fzf-tab:complete:bat:*' fzf-preview 'bat --color=always -p $realpath'
zstyle ':fzf-tab:*' use-fzf-default-opts yes

# zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
# }}}

# press `e` to edit current unexecuted command in vim
# autoload -U edit-command-line
# zle -N edit-command-line
# bindkey -M vicmd e edit-command-line

zinit ice wait lucid
eval "$(zoxide init --cmd cd zsh)"

. "$HOME/.atuin/bin/env"

eval "$(atuin init zsh)"

export ATUIN_NOBIND="true"

if ! which atuin &> /dev/null; then return 1; fi
# bindkey '^I' _atuin_search_widget

export ATUIN_NOBIND="true"
eval "$(atuin init zsh --disable-up-arrow)"
fzf-atuin-history-widget() {
    local selected num
    setopt localoptions noglobsubst noposixbuiltins pipefail no_aliases 2>/dev/null

    selected=$(atuin history list --cmd-only --reverse=false | awk '!seen[$0]++' | nl -w 1 -n rz | fzf)
    local ret=$?
    selected=$(echo $selected | sed 's/^\W*[0-9]*\t//')
    if [ -n "$selected" ]; then
        # the += lets it insert at current pos instead of replacing
        # LBUFFER+="${selected}"
        LBUFFER+="${selected}"
    fi
    zle redisplay
    return $ret
}
zle -N fzf-atuin-history-widget
# bindkey '^R' fzf-atuin-history-widget
FPATH="$HOME/.docker/completions:$FPATH"

export PATH="$HOME/.cargo/bin:$PATH"

export PATH="/Applications/Docker.app/Contents/Resources/bin/:$PATH"

treefetch

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH=$PATH:$HOME/go/bin

alias python="python3"



# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/angelo-f/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/angelo-f/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/angelo-f/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/angelo-f/Downloads/google-cloud-sdk/completion.zsh.inc'; fi

# Swap a symlink with its target, so:
#   link -> target
# becomes:
#   target -> link
#
# Usage:
#   swap_symlink_with_target <symlink_path>
swap_symlink_with_target() {
  local link="$1"
  local target tmp link_dir target_parent

  if [ -z "$link" ]; then
    echo "usage: swap_symlink_with_target <symlink_path>" >&2
    return 2
  fi

  if [ ! -L "$link" ]; then
    echo "error: '$link' is not a symlink" >&2
    return 2
  fi

  # Resolve the symlink's immediate target (do not resolve chains).
  target="$(readlink -- "$link")"
  if [ -z "$target" ]; then
    echo "error: could not readlink '$link'" >&2
    return 1
  fi

  # Make target absolute if it's relative to the link's directory.
  link_dir="$(cd -- "$(dirname -- "$link")" && pwd -P)" || return 1
  if [[ "$target" != /* ]]; then
    target="$link_dir/$target"
  fi

  if [ ! -e "$target" ]; then
    echo "error: target does not exist: '$target'" >&2
    return 1
  fi

  # Require same parent directory so the "flip" is well-defined and atomic.
  target_parent="$(cd -- "$(dirname -- "$target")" && pwd -P)" || return 1
  if [ "$target_parent" != "$link_dir" ]; then
    echo "error: link and target must be in the same directory for an atomic swap" >&2
    echo "       link dir:   $link_dir" >&2
    echo "       target dir: $target_parent" >&2
    return 2
  fi

  # Temp name in the same directory to keep mv atomic (same filesystem).
  tmp="${link_dir}/.swap_symlink_tmp.$$.$RANDOM"
  if [ -e "$tmp" ] || [ -L "$tmp" ]; then
    echo "error: temp path already exists: '$tmp'" >&2
    return 1
  fi

  # Atomic-ish flip (all renames within same dir)
  mv -T -- "$target" "$tmp" || return 1
  mv -T -- "$link"   "$target" || { mv -T -- "$tmp" "$target"; return 1; }

  # Create symlink that points to the *new* target name (the old link name).
  # Use basename to keep it relative within the directory.
  ln -s -- "$(basename -- "$link")" "$tmp" || {
    # rollback best-effort
    mv -T -- "$target" "$link" 2>/dev/null
    mv -T -- "$tmp" "$target" 2>/dev/null
    return 1
  }

  mv -T -- "$tmp" "$link" || {
    # rollback best-effort
    rm -f -- "$tmp" 2>/dev/null
    mv -T -- "$target" "$link" 2>/dev/null
    mv -T -- "$tmp" "$target" 2>/dev/null
    return 1
  }

  return 0
}

review() {
  if [ "$#" -eq 0 ]; then
    printf 'usage: review <shell command>\n' >&2
    return 2
  fi

  local prompt
  prompt="$(cat <<EOF
review the output of the following command.

identify:
- bugs
- regressions
- security risks
- performance issues
- missing tests

do NOT run any kinds of tests. only review them.

report findings ordered by severity. include file and line references where possible.

!$*
EOF
)"

  opencode run \
    --model "openai/gpt-5.6-sol-fast" \
    --agent "plan" \
    --variant "high" \
    --thinking "false" \
    "$prompt"
}


export OPENCODE_EXPERIMENTAL_LSP_TOOL=true
export OPENCODE_ENABLE_EXA=1

export PATH="$PATH:/Users/angelo-f/Library/Application Support/ivm/bin"
