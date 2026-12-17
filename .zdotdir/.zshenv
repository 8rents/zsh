# zshenv (env.zsh)
# ================
# symlink: $HOME/.zshenv -> ~/dotfiles/shells/zsh/env.zsh
# realpath: ~/dotfiles/shells/zsh/.zdotdir/.zshenv
# The environment is instances or the zsh shell run inside. This is the user environment configuration file. This contrasts the systems zsh environment file which is located @ etc/.zshenv. System files run right before the user counterparts. The values cascade, meaning if the same value or option is defined in both user and system  files, the value is reassigned to the user values. This happens because the user files are called after system files.

# ________________________________________________________________

# This file is sourced for zsh instances that are:

# - [x] Interactive (User enter commands in the terminal (not commands read from a script)
# - [x] Login (The default shell for the terminal)

# sourced first before any other user zsh start up files

# ________________________________________________________________

# Important Environment Paths
# ---------------------------
# $TERMUX                           = com.termux
# $FILES, $TERMUX__ROOTFS_DIR       = com.termux/files
# $HOME, ~                          = com.termux/files/home
# $XDG_CONFIG_HOME, $DOTFILES       = $HOME/dotfiles
# $Z                                = $DOTFILES/shells/zsh
# $SYSTEM                           = $HOME/.system
# $ANDROID                          = /storage/emulated/0/, ~/android
# ________________________________________________________________

# Path environmental variables
# ============================
# files or shell scripts that are in directories included in $PATH can be called from any directory as if user is currently in that directory. Scripts do not need to be preceeded with ./ when being called.
# note: the HOME environment variable is defined in editor config file in (dotfiles/termux/termux.properties)
export PATH="$HOME/bin:$PATH"
# path+=("$HOME/bin")

# Termux Files Directory (contains usr & home) (../../)
export FILES="$TERMUX__ROOTFS_DIR"


# Dotfiles (default: ~/.config)
# -----------------------------
# User level configs.
# analogous to /etc for system configs

# This sets the location of config files (aka dotfiles)
# commenting this or leaving it blank or settings it to a directory that doesnt exist all results in XDG_CONFIG_HOME being set to it's.:21 default value:  ~/.config.

# Set this for a custom config (dotfiles) directory
export CONFIG="$HOME/.config"
export SYSTEM="$HOME/.system"


# XDG Folders (X Desktop Group Folders)
# =====================================
# XDG is a set of standards and specifications used (but not strictly enforced) across Linux distros.
# It's divided into 2 main groups:
# - XDG User directories: for personal configs & files
# - XDG Base directories: for apps and system data


# XDG User Directories
# --------------------
# User configuration files that are versioned by git
# analogous to /etc for system configs
# Default: $HOME/.config
# check if $CONFIG is:
#   1. set          (-v)
#   2. not empty    (-n)
#   3. a directory  (-d)
# If any of the 3 are not true the value of XDG_CONFIG_HOME is ~/.config
if [[ -n $CONFIG && -d $CONFIG ]]; then
  export XDG_CONFIG_HOME=$CONFIG
fi

# DOTFILES (or DF) are how I personally prefer to refer to my CLI configs folder. The value is set to the value of XDG_HOME_CONFIG which is the value of CONFIG. XDG_HOME_CONFIG. If CONFIG is not set or empty the default value of XDG_HOME_CONFIG is used, which is ~/.config.
export DOTFILES=$XDG_CONFIG_HOME


# XDG Base Directories
# --------------------
# Apps and system cache files that are never need to be directly touched by the user


# system directory custom locations
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# if System_dir is set & it is an actual directory
# check if $SYSTEM is:
#   1. set          (-v)
#   2. not empty    (-n)
#   3. a directory  (-d)
# If any of the 3 are not true data, state, cache, runtime will be set to default dirs
if [[ -n $SYSTEM && -d $SYSTEM ]]; then

# Data files
# User-specific data files (e.g., local logs, plugins, game saves)
# Default: $HOME/.local/share
export XDG_DATA_HOME="$SYSTEM/data"

# User state files
# analogous to /var/lib for system state
# Persistent state data (e.g., history, logs, current session state)
# Default: $HOME/.local/state
export XDG_STATE_HOME="$SYSTEM/state"

# Cached data
# analogous to /var/cache for system
# Non-essential cached data that can be safely deleted
# Default: $HOME/.cache
export XDG_CACHE_HOME="$SYSTEM/cache"

# User-specific runtime data
# analogous to /var/run for runtime data
# Temporary runtime files, sockets, and session-specific locks
# Default: /run/user/$UID
export XDG_RUNTIME_DIR="$SYSTEM/runtime"

fi


# XDG System (all users) config directories
# ------------------------------------------
# System-wide configuration directories (colon-separated fallback list)
# Unless adminiatering multiple uswrs theres no reason to change these. Both commented values are the current defaults that are being used
# Default system configs
# export XDG_CONFIG_DIRS="/etc/xdg"

# System-wide data directories (colon-separated fallback list).
# export XDG_DATA_DIRS="/usr/local/share:/usr/share"



# ZSH Environment Configs
# =======================
# Shell adjustments that apply to all instances of the zsh shell. Scripts, terminals, configs etc...
# where as zshrc is only for intwractive terminal instances

# Z is the patuh to this repo
export Z="$XDG_CONFIG_HOME/zsh"

# zsh dot dir
# -----------
# This is where zsh will actually read & create configuration & start up files.
# This directory is hidden because you should never need to directly access these files
# instead use the renamed and non-hidden aliases in the zsh ($Z) folder.
export ZDOTDIR=$Z/.zdotdir


# Android partition Paths
# =======================
export SDCARD=/storage/00F6-93DE
export ANDROID=$HOME/android
export MUSIC=$SDCARD/Music


# Default Programs
# ================
# set commonly used environmental variables

# Bat Theme
export BAT_THEME="Catppuccin Mocha"

# Aspell
export ASPELL_CONF="home-dir $XDG_CONFIG_HOME/aspell"

# CLI editor
export EDITOR="nano"
# nano, neovim, emacs

# GUI Editor
# export VISUAL="vscode"
# vscode, subl, mate

# Spell Checker
export SPELL="aspell"
# aspell, hunspell

# Pager
export PAGER="most"
# less, most, cat, bat

# Pager on manpages
# export MANPAGER="sh -c 'col -bx | bat -l man -p'"
