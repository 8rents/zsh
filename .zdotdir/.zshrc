# 4. zshrc (rc.zsh)
# ================
# Sourced 4th after zshenv, zprofile and zlogin
# ZSH User Run Commands for Android. The rc file is sourced for interactive instances of zsh and the most common file to add configuration options to. It differs from `zprofile` only in that it is called before `zlogin`. Otherwise zprofile (profile.zsh) and zshrc (rc.zsh) address the same instance types. `zshrc` values trump `zprofile` values becauae it is called after zprofile. zshrc however is called before zlogin (login.zsh)

# - [x] Interactive (User enter commands in the terminal)
# - [ ] Login (The default shell for the terminal)

# Updated: Tuesday, September 15th 2026 @ 2:29am


# Sections
# ======================
# Paths
# History
# Completions
# Changing Directories
# zsh line editor
# Input
# Aliases & Plugins
# Startup Commands
# Further Reading


# Path Variables
# --------------
# Exported paths. Most of these are defined in zshenv. The ones found here only apply to interactive sessions (an actaual terminal window as opposed to a script)


# Session (Local) Variables
# ~~~~~~~~~~~~~~~~~~~~~~~~

# rsync log
RS_LOG=$HOME/logs/rsync.log

# oh my posh themes dir
THEMES="$DOTFILES/ohmyposh/themes"

# ui assets library
UI="$ANDROID/Settings/Brent/UI"
UI="$ANDROID/Files/Design/UI"

# aliases durectory
ALIASES="$Z/aliases"

# plugins
LIB="$Z/plugins"

# History file location
HISTFILE=$Z/logs/history.log

# History file size and line limits (whichever is first)
HISTSIZE=10000 # kilobytes
SAVEHIST=100000 # Lines


# History
# -------
# Tracks history of user commands in interactive terminal sessions
# Docs: zsh.sourceforge.io/Doc/Release/Options.html#History


# If the internal history needs to be trimmed to add the current command line, setting this option will cause the oldest history event that has a duplicate to be lost before losing a unique event from the list.
setopt hist_expire_dups_first

# When searching for history entries in the line editor, do not display duplicates of a line previously found, even if the duplicates are not contiguous
setopt hist_find_no_dups

# Remove command lines from the history list when the first character on the line is a space, or when one of the expanded aliases contains a leading space. Only normal aliases (not global or suffix aliases) have this behaviour. Note that the command lingers in the internal history until the next command is entered before it vanishes, allowing you to briefly reuse or edit the line. If you want to make it vanish right away without entering another command, type a space and press return."
setopt hist_ignore_space

# This option both imports new commands from the history file, and also causes your typed commands to be appended to the history file (the latter is like specifying INC_APPEND_HISTORY, which should be turned off if this option is in effect). The history lines are also output with timestamps ala EXTENDED_HISTORY (which makes it easier to find the spot where we left off reading the file after it gets re-written)."
setopt share_history


# Completions (zstyle)
# ====================
# Command completions (using tab) and logic
# zsh.sourceforge.io/Doc/Release/Options.html#Completion


# Load the new zsh completion system
autoload -U color compinit; compinit

# If a completion is performed with the cursor within a word, and a full completion is inserted, the cursor is moved to the end of the word.
setopt always_to_end

# If unset, the cursor is set to the end of the word if completion is started. Otherwise it stays there and completion is done from both ends.
setopt complete_in_word

# Automatically use menu completion after the second consecutive request for completion, for example by pressing the tab key repeatedly. This option is overridden by MENU_COMPLETE.
setopt auto_menu

# On an ambiguous completion, instead of listing possibilities or beeping, insert the first match immediately. This option overrides AUTO_MENU.  Unset to unblock auto_menu
unsetopt menu_complete

# Make globbing case insesitive
setopt nocaseglob

# Enables extended globbing support
setopt extended_glob

# Matcher Lists
# -------------
# Regexes to assist in globbing and tab completions

# Upper/lower case & hyphen/underscore insensitive completions
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}'


# Changing Directories
# ====================
# zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories

# Make cd push the old directory onto the directory stack
setopt auto_pushd

# If a command is issued that can’t be executed as a normal command and the command is the name of a directory, perform the cd command to that directory
unsetopt auto_cd

# Exchanges the meanings of ‘+’ and ‘-’ when used with a number to specify a directory in the stack
# `cd -3` goes back three directories in the cd stack. I do this because `cd -<n>` matches `git checkout @{-<n>}` better than `cd +<n>` does
setopt pushd_minus

# Resolve symbolic links to their true values when changing directory. This also has the effect of CHASE_DOTS, i.e. a ‘..’ path segment will be treated as referring to the physical parent, even if the preceding path segment is a symbolic link
setopt chase_links


# ZLE (ZSH Line Editor)
# =====================
# https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html
# run-help is like man for builtin. run-help is normally aliased to man. so remove the alias (if there was no alias, suppress the error output)


# Input
# =====
# https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput

# Turns on interactive comments; comments are a line beginning with a hash (#)
# That is, enable comments in the terminal. Nice when copying and pasting from documentation/tutorials, and disable part of a command pulled up from history.
setopt interactivecomments

# If this option is unset, output flow control via start/stop characters (usually assigned to ^S/^Q) is disabled in the shell’s editor.
unsetopt flow_control


# Prompt
# ======
# https://zsh.sourceforge.io/Doc/Release/Options.html#Prompting
# set, parameter expansion, command substitution and arithmetic expansion are performed in prompts. Substitutions within prompts do not affect the command status.
# unsetopt prompt_subst


# Extensions
# ==========
# Aliases, plugins & functions that extend zsh's capabilities

# Autoload aliases
# The 2 loops use the `find`tead of globbing with loading engine for Termux environments. Termux has an unfortunate bug w/ globbing during shell start upt
if [ -d "$ALIASES" ]; then
    for file in $(find "$ALIASES" -maxdepth 1 -type f -name "*.zsh"); do
        source "$file"
    done
fi

# Load the advanced run-help function
autoload -Uz run-help

# Autoload plugins
# ----------------
# Plugins are added via the `plugins` array as github user/repo
# Plugins directory is:$Z/lib
plugins=(
"zsh-users/zsh-autocomplete"
)

# Functions file
# -------------------
# functions that are too small to be plugins, but too complex to be aliases or plugins in development
source "$Z/functions.zsh"


# Start up commands
# =================
# Commads that will run when a new terminal is opened

# tmux
# ----
# Create a tmux instance if there is not one already
if [[ ! -v TMUX  ]]; then
    tmux new -A -s android
fi

# oh my posh
# --—-------
# prompt engine

eval "$(oh-my-posh init zsh --config $THEMES/custom/8rents.omp.json)"
# eval "$(oh-my-posh init zsh)"

# Neofetch
# --------
# Show system info when new terminal window opens
neofetch


# Links
# =====
# - [Git Repo](https://github.con/8rents/zsh/tree/android)
# - [Source of Comments](https://zsh.sourceforge.io/Guide/zshguide02.html)