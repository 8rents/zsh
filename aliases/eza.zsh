# Eza Aliases
# ===========
# The modern ls replacememt
# Author: github.com/8rents

# Simple one line per item list
# -----------------------------
# options: 1 line per entry, show indicator for file type, show file icons, list folders above files, dont quote files with spaces, add color depth
# Note: each of these are built off of the previous one
alias l="eza \
 --oneline \
 --classify \
 --icons \
 --group-directories-first \
 --sort=type \
 --no-quotes \
 --color-scale all \
 --color-scale-mode=gradient \
 --ignore-glob=\".git|node_modules\" \
"

# simple list + hidden folders
alias la="l -A"

# high detail list (inherits la)
alias lll="la \
 --long \
 --header \
 --git \
 --smart-group \
 --time-style=long-iso \
"

# medium detail list w/ dotfiles
alias ll="lll \
 --no-user \
 --header \
 --git \
 --smart-group \
 --time-style=relative \
"


# Trees lists @ max depths
# ------------------------
# l,ll,lll in tree form @ max depth

# simple tree
alias lt="l \
 --tree \
"

# medium detail tree
alias llt="ll \
 --tree \
"

# detailed tree (inherit from line 21)
alias lllt="lll \
 --tree \
"


# Trees @ varying depths
# ----------------------
# these inherit from the trees @ max depths (line 37-56)

# simple
alias lt2="lt -1L 2"
alias lt3="lt -1L 3"
alias lt4="lt -1L 4"

# medium
alias llt2="llt -L 2"
alias llt3="llt -L 3"
alias llt4="llt -L 4"

# Detail
alias lllt2="lllt -L 2"
alias lllt3="lllt -L 3"
alias lllt4="lllt -L 4"


# Notes
# -----
# - Interesting eza options --long --recurse --grid --follow-symlinks


# Functions
# =========

# auto eza after cd
# -----------------
# Immediately after changing directory with cd or other, eza will run listing the contents of the folder and displaying its name. if eza isnt installed ls will be subsituted. if the folder has more than 50 items it will display in compact grid view
autoload -U add-zsh-hook
eza_after_cd() {
    # Check if eza is installed first
    if ! command -v eza &> /dev/null; then
        # clear
        print -P "\n%F{blue}📂 %~%f"
        ls -la
        return 0
    fi

    # Count items excluding .git and node_modules
    local max_items=50
    local item_count
    item_count=$(ls -1A 2>/dev/null | grep -vE '^(\.git|node_modules)$' | wc -l)

    # Clear the terminal screen
    # clear

    # Print the current directory path (Zsh %~ format shows ~ for home)
    print -P "\n%F{cyan}📁 Current Directory: %B%~%b%f"

    if [ "$item_count" -gt "$max_items" ]; then
        # Compact grid view for large directories
        # echo "⚠️  Large directory ($item_count items) -> Compact Grid View"
        eza --grid --icons --group-directories-first --no-quotes --sort=type --ignore-glob=".git|node_modules"
    else
        # Detailed list view with Git info for standard directories
        eza -1 --git --icons --group-directories-first --no-quotes --sort=type --ignore-glob=".git|node_modules"
    fi
}
add-zsh-hook chpwd eza_after_cd
