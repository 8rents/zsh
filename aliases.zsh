# Common
# ======
# Common & miscelanious aliases


# Abc's
# -----
# Lemme tell you somethin' about our ABC style

# a is for hidden agena (dot files)
alias a="la"
alias b="bat"
alias c="cd"
alias d="dirs -v"
alias e="echo"
#alias f="fzf"
alias g="git"
alias h="history"
alias i="ifconfig"
# alias j=""
alias k="kill"
# alias l="eza" #defined in eza.zsh
alias m="more"
alias n="nano"
alias nn="n -v"
alias nv="nn"
alias o="oh-my-posh"
alias p="gpg --armor --symmetric --cipher-algo AES256"
alias q="exit" #quit
alias r="rsyncy"
alias s="echo $SHELL"
alias t="date" #aka time
alias u="uptime"
alias v="nvim"
alias w="whereis"
alias x="cd $XDG_CONFIG_HOME"
#alias y=""
alias z="cd $Z"
# A, A, ABC style

# cd to # in dirstack
for index ({1..9}) alias "$index"="cd +${index}"; unset index

# cp - recurse, interactive overright, verbose output
alias cp="cp -riv"


# apt
# ===
# Apt package manager aliases

# install package(s)
alias ai="apt update; apt install -y"

# get info about a packages
alias ainfo="apt info"

# search for package
alias as="apt search"

# full system update
alias afu="apt update; apt full-upgrade -y"
alias aup="apt update; apt -y upgrade"
# uninstall package & deps
alias aun="apt purge -y"


# Audio Aliases
# =============
#
# flac library
# export FLACS="$ANDROID/Media/Audio/Music/Library/flac"

# Finds all flac files in music library flac folder
# Abstract this command into a function with variable location and LAME sertings
# alias flac2lame='find "$FLACS" -name "*.flac" -print0 | xargs -0 flac2mp3-v2'

# Prints list of backed up albums
# by listing all folders exactly 2 levels deep from wd
alias listalbums="find -mindepth 2 -maxdepth 2 -type d | sed 's|^\./||' | sed 's|/| - |g'"


# Rewrite the flac2mp3 scripts

alias cflac2dirs="$EDITOR $DOTFILES/flac2dirs/config.yml"
alias cflac2opus="$EDITOR $DOTFILES/flac2opus/config.yml"

alias check_music_processing="clear; lt2 ~/sdcard/Music/Processing/"

alias opus_no_opus_files_show="find $MUSIC/Library/Opus -type f ! -iname '*.opus' -print0"
alias nonopusfiles_size="find $MUSIC/Library/Opus -type f ! -iname '*.opus' -print0 | xargs -0 du -hc"


# Edit Conf files
# ---------------
# $EDITOR is defined in .zshenv

# Edit zsh environment file
alias zenv="$EDITOR $Z/env.zsh"

# Edit zsh config
alias zrc="$EDITOR $Z/rc.zsh"

# Edit all zsh startup files
alias zconf="$EDITOR $Z/{aliases/zsh,logout,login,profile,rc,env}.zsh"

# Edit Nano conf
alias tconf="$EDITOR $DOTFILES/nano/nanorc"

# Edit tmux conf
alias tconf="$EDITOR $DOTFILES/tmux/tmux.conf"

# Edit gitconfig
alias gconf="$EDITOR $DOTFILSS/git/config"

# Quick edit the general to do list
alias td="$EDITOR $HOME/TODO.md"


# Markdown
# --------

# Open the home folder in glow
alias md="glow $HOME"

#music notes
alias music_notes="glow ~/android/Music/Notes"

alias bp="nano $HOME/backup-plan.md"

# Open Android Notes in glow
alias notes="glow $ANDROID/Files/Notes"

# reload termux
alias trs="termux-reload-settings"

# Reload Zsh
alias rl="exec zsh"

# Remove the basic man alias if it exists
unalias run-help 2>/dev/null

# Map the standard 'help' command to 'run-help'
alias help="run-help"

alias colortest="clear && trs && neofetch && lllt -L 1 && llltime"

# Nano .save files created by nano
# list them
alias nano_save_files_show_from_here="find . -type f -name '*.save' -ls"
alias nano_save_files_show_all="find ~ -type f -name '*.save' -ls"

# delete them
alias nano_save_files_delete_from_here="find . -type f -ls -name '*.save' -delete"
alias nano_save_files_delete_all="find ~ -type f -name '*.save' -delete -ls"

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



# Oh My Posh Aliases
# ==================


# oh my posh
alias ohmyposh="oh-my-posh"
alias omp="oh-my-posh"

# enable live reload
alias omp_dev="omp enable reload"
alias omp_rl="omp-dev"

# end live reload session
alias omp_dev_end="omp disable reload"
alias omp_rl_end="omp disable reload"

# Font management
alias omp_f="omp font"
alias omp_fl="omp font list"
alias omp_fi="omp font install"

# rsync aliases
# =============
# Using rsyncy (in bin) instead of rsync. rsync with a progress bar
# Each type of merge has a mirror counterpart & each commamd has a test

# log file
RS_LOG=$DOTFILES/rsync/transfer.log

# merge basis
# -----------
# based on times and sizes.
# Mirror is the same as merge except with delete enabled

alias merge="\
rsyncy\
 --recursive\
 --update\
 --human-readable\
 --info=STATS1\
 --log-file=${RS_LOG}"
alias merge_test="merge -n"

# mirror
# ------
# deletes files not on sender  [based on merge]
alias mirror="merge --delete-after"
alias mirror_test="mirror --list-only"


# merge with meta info
# --------------------
# attempts to copy perms, owner, group, devices, specials
alias merge_wmeta="\
merge\
 --perms\
 --hard-links\
 --links\
 --devices\
 --specials"
alias merge_wmeta_test="merge_wmeta --list-only"

# mirror with file meta info
alias mirror_wmeta="merge_wmeta --delete-after"
alias mirror_wmeta_test="mirror_wmeta --list-only"

# Compare by Checksum
# -------------------
# checksum is merge using hash instead of modification times
alias merge_checksum="merge --checksum"
alias merge_checksum_test="merge_checksum --list-only"

# mirror checksum
alias mirror_checksum="merge_checksum --delete-after"
alias mirror_checksum_test="mirror_checksum --list-only"


# Copy directories only
# ---------------------
# Only copy directories and their structure
alias merge_only_dirs="merge\
 --include=\"*/\"\
 --exclude=\"*\""
alias merge_only_dirs_test="merge_only_dirs --list-only"

# Mirror directories only
alias mirror_only_dirs="merge_only_dirs --delete-after"
alias mirror_only_dirs_test="mirror_only_dirs --list-only"


# Notable Options
# ---------------
# --update					# Skip newer files
# --partial					# Allow partial transfers
# --preallocate				# Preallocates space for new files
# --recursive				# copy sub-directories
# --times					# try to copy timestamps
# --human-readable			# human readable file sizes
# --info=ALL1				# transfer stats
# --itemize-changes			# show each change
# --log-file=${RS_LOG}"		# set log file
# --dry-run					# simulate transfer but don't copy
# --list-changes			# list changes, but don't copy
