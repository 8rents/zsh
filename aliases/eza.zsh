## Eza Aliases
## ===========
# About: Improving eza, the modern ls replacement. Each of these aliases inherits the values of the previous one, ultimately crafting the perfect set of defaults to list the fuck out of ur filez,.
# Author:Brenton Holiday
# GitHub: github.com/8rents/zsh


## Alias Types

# 1. Regular Lists [l,la,ll,lll]
# 2. Times Lists [ltime,lltimellltime]
# 3. Tree Lists [lt,llt,lllt[2,3,4]]


## simple oneline list (eza basis)
alias l="eza\
 --oneline\
 --classify\
 --icons\
 --group-directories-first\
 --sort=type\
 --no-quotes\
 --color-scale all\
 --color-scale-mode=gradient\
 --ignore-glob=\".git|node_modules\""

# simple list + hidden folders (inherits la)
alias la="l\
 --almost-all"

# med list (with hidden files and sizes)
alias ll="la\
 --long\
 --total-size\
 --git\
 --no-user\
 --smart-group\
 --no-permissions\
 --time-style=relative"

# high detail list (inherits la)
alias lll="la\
 --long\
 --total-size\
 --header\
 --git\
 --smart-group\
 --modified\
 --no-permissions\
 --octal-permissions\
 --time-style=iso"

# Show Times (list (l/ll/lll)
# ----------

# simple list
alias ltime="la\
 --header\
 --long\
 --no-user\
 --smart-group\
 --no-permissions\
 --no-filesize\
 --modified\
 --accessed\
 --changed\
 --time-style=relative"

# med detailed times
alias lltime="ltime\
 --time-style=iso"

alias llltime="ltime\
 --time-style=long-iso"


# Trees lists @ max depths
# ------------------------
# l,ll,lll in tree form @ max depth

# simple tree
alias lt="l --tree"

# medium detail tree
alias llt="ll --tree"

# high detailed tree
alias lllt="lll --tree"


# Trees @ varying depths
# ----------------------
# these inherit from the trees @ max depths (line 37-56)

# simpleéd
alias lt2="lt --level 2"
alias lt3="lt --level 3"
alias lt4="lt --level 4"

# medium
alias llt2="llt --level 2"
alias llt3="llt --level 3"
alias llt4="llt --level 4"

# Detail
alias lllt2="lllt --level 2"
alias lllt3="lllt --level 3"
alias lllt4="lllt --level 4"



## Notable Options
## ===============
# The following are the options that are used in this functions and aliases file

## Simple Ass Lists
## ----------------
# One line peritem

# --oneline						# one item per line
# --classify					# show hints as to type
# --icons						# diaplay icons in list
# --group-directories-first		# put directories first
# --sort=type					# sort by type
# --no-quotes					# Don't quote names
# --color-scale all				# Gradient colorong for all values
# --color-scale-mode=gradient	# Gradient color scale
# --ignore-glob					# File names to ignore

## Detail lists
## ------------
# --almost-all					# show hidden files
# --long						# detailed lists
# --total-size					# show size for folders
# --git							# show git info
# --smart-group					# only show group if differwnt than name
# --time-style=relative			# last week, yesterday
# --time-style=long-iso			# year-mo-da hr:mi:se
# --octal-permissions			# show permissons in 3 digits

# Functions
# =========

# auto eza after cd
# -----------------
# Immediately after changing directory with cd or other, eza will run listing the contents of the folder and displaying its name. if eza isnt installed ls will be subsituted. if the folder has more than 50 items it will display in compact grid view

autoload -U add-zsh-hook
eza_after_cd() {
    # Check for eza, If eza isn't installed run `ls -la` and exit
    if ! command -v eza &> /dev/null; then
        # clear
        print -P "\n%F{blue}📂 %~%f"
        ls -la
        return 0
    fi

    # Set Max items for regular ls view
    local max_items=50

  	# Define item count to count directory items
    local item_count

    # Count items in directory (excluding .git and node_modules)
    item_count=$(ls -1A 2>/dev/null | grep -vE '^(\.git|node_modules)$' | wc -l)

    # Optionally Clear the terminal screen
    # clear

    # Print the current directory path (Zsh %~ format shows ~ for $home)
    print -P "\n%F{cyan}📁 Current Directory: %B%~%b%f"

	# If the directory contains more than max_items then:
	# Use Compact grid view for large directories
    if [ "$item_count" -gt "$max_items" ]; then

        # echo "⚠️  Large directory ($item_count items) -> Compact Grid View"
        # Simple ass list in grid view for large directories
        eza\
          --grid\
          --icons\
          --group-directories-first\
          --no-quotes\
          --sort=type\
          --ignore-glob=".git|node_modules"

    # Otherwise show simple list w/ each item on it's own line
    else

        # Simple ass list on 1 line
        eza \
          --oneline\
          --icons\
          --group-directories-first\
          --no-quotes\
          --sort=type\
          --ignore-glob=".git|node_modules"
    fi
}
add-zsh-hook chpwd eza_after_cd

