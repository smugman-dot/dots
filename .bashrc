# ==========================================
#  Modern Bash Configuration
# ==========================================

# ===== Clean colored Bash prompt =====

GREEN=$'\033[0;32m'
CYAN=$'\033[0;36m'
BLUE=$'\033[0;34m'
PURPLE=$'\033[0;35m'
YELLOW=$'\033[0;33m'
GRAY=$'\033[0;90m'
RESET=$'\033[0m'


# Git branch indicator
parse_git_branch() {
    git branch --show-current 2>/dev/null
}

# Two-line prompt
PS1='\n\[\033[0;32m\]┌──\[\033[0m\] \[\033[0;36m\]\u@\h\[\033[0m\] \[\033[0;90m\]in\[\033[0m\] \[\033[0;34m\]\w\[\033[0m\] \[\033[0;35m\]$(parse_git_branch)\[\033[0m\]\n\[\033[0;32m\]└─\[\033[0m\] \[\033[0;33m\]\$\[\033[0m\] '
export PATH="$HOME/.local/bin:$PATH:/opt/android-sdk/platform-tools/"

# ==========================================
#  Prompt
# ==========================================


# Set terminal title (common terminal emulators)
case "$TERM" in
    xterm*|rxvt*|tmux*|screen*)
        PROMPT_COMMAND='printf "\033]0;%s@%s: %s\007" "$USER" "$HOSTNAME" "$PWD"'
        ;;
esac

# ==========================================
#  Aliases
# ==========================================

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias home='cd ~'
alias c='clear'
alias cls='clear'
alias reload='source ~/.bashrc'

# Better listings
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'
alias lt='ls -lahtr --color=auto'

# Safer file operations
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -Iv'

# Search
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# System information
alias myip='curl -s https://api.ipify.org; echo'
alias ports='ss -tuln'
alias mem='free -h'
alias disk='df -h'
alias usage='du -sh ./* 2>/dev/null | sort -h'
alias path='printf "%s\n" "${PATH//:/\\n}"'

# Processes
alias psg='ps aux | grep -i'
alias top='htop 2>/dev/null || top'

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -15'
alias gd='git diff'

# ==========================================
#  History
# ==========================================

HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
HISTTIMEFORMAT='%F %T  '
shopt -s histappend
shopt -s checkwinsize
shopt -s cmdhist

# Save history after each command
PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }history -a"

# ==========================================
#  Completion
# ==========================================

if ! shopt -oq posix; then
    if [[ -f /usr/share/bash-completion/bash_completion ]]; then
        source /usr/share/bash-completion/bash_completion
    elif [[ -f /etc/bash_completion ]]; then
        source /etc/bash_completion
    fi
fi

# ==========================================
#  Handy Functions
# ==========================================

mkcd() {
    mkdir -p -- "$1" && cd -- "$1"
}

extract() {
    if [[ -f "$1" ]]; then
        case "$1" in
            *.tar.bz2) tar -xjf "$1" ;;
            *.tar.gz|*.tgz) tar -xzf "$1" ;;
            *.tar.xz) tar -xJf "$1" ;;
            *.zip) unzip "$1" ;;
            *.7z) 7z x "$1" ;;
            *.rar) unrar x "$1" ;;
            *) echo "Unsupported archive: $1"; return 1 ;;
        esac
    else
        echo "File not found: $1"
        return 1
    fi
}

# Welcome message
if [[ $- == *i* ]]; then
    printf '\n%b  Welcome back, %s%b\n' "$CYAN" "$USER" "$RESET"
    printf '%b  %s%b\n\n' "$GRAY" "$(date '+%A, %d %B %Y')" "$RESET"
fi
