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
# Antigen (plugin manager)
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

# ui assets library
UI=$ANDROID/Files/Design/UI

# aliases directory
ALIASES=$Z/aliases

# functions directory
FUNCTIONS=$Z/functions

# plugins
PLUGINS=$Z/plugins"

# History file location
export HISTFILE=$Z/logs/history.log

# History file size and line limits (whichever is first)
HISTSIZE=10000 # kilobytes
SAVEHIST=10000 # Lines


# Antigen (Plugin Manager)
# ========================
# ADOTDIR — This directory is used to store all the repo clones, your bundles, themes, caches and everything else Antigen requires to run smoothly. Defaults to $HOME/.antigen.
ADOTDIR=$Z/plugins

# ANTIGEN_LOG — Use this configuration to define where Antigen should store log information. By default logging is disabled. Use ANTIGEN_LOG=/path/to/antigen.log to activate it, useful when debugging failing bundle installs.
ANTIGEN_LOG=$Z/logs/antigen.log

# ANTIGEN_CACHE — This configures the path to the cache init file, where Antigen stores it's cached bundles. Defaults to $ADOTDIR/init.zsh. Set to false to disable caching mechanism.
ANTIGEN_CACHE=$Z/plugins/cache.zsh

# ANTIGEN_COMPDUMP — Use this configuration to define where zshs completion system should store completion's dump file. Defaults to $ADOTDIR/.zcompdump.
ANTIGEN_COMPDUMP=$Z/completions/_antigen

# ANTIGEN_BUNDLES — This directory is used to store bundle clones. Defaults to $ADOTDIR/bundles.
ANTIGEN_BUNDLES=$Z/plugins

# ANTIGEN_LOCK — Use this configuration to define where Antigen should create .lock files.
ANTIGEN_LOCK=$ADOTDIR/.locks
# ANTIGEN_DEBUG_LOG — On develop mode define the debug log path.

# ANTIGEN_AUTO_CONFIG — This configuration determines if Antigen should auto detect configuration files to check for changes (see ANTIGEN_CHECK_FILES). Default true.
ANTIGEN_AUTO_CONFIG=TRUE

# ANTIGEN_CHECK_FILES — Use this configuration to tell Antigen which files to check for configuration changes, this is to avoid doing antigen-reset manually. It's auto-determined if ANTIGEN_AUTO_CONFIG is enabled (default), otherwise use typeset -a ANTIGEN_CHECK_FILES=(/path/to/.antigenrc /path/to/.zshrc /path/to/other).
ANTIGEN_CHECK_FILES=$ZDOTDIR/.zshrc
# ANTIGEN_CLONE_ENV, ANTIGEN_CLONE_OPTS, ANTIGEN_SUBMODULE_OPTS — Use to control how Antigen perform cloning repositories and fetching submodules from bundles. These are flags for git-clone and git-submodule commands, respectivelly.

# ANTIGEN_DEFAULT_REPO_URL — This is the default repository url that is used for bundle commands. The default value is robbyrussell's oh-my-zsh repo, but you can set this to the fork url of your own fork.

# ANTIGEN_PREZTO_REPO_URL — This is the repository url for cloning and updating Prezto. The default value is sorin's prezto repository (sorin-ionescu/prezto).

# ANTIGEN_MUTEX — Enable or disable lock extension's mutex checking. This is to prevent multiple bundle installation happening at once



# History
# =======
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


# Changing Directories
# ====================
# zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories

# Make cd push the old directory onto the directory stack
setopt auto_pushd

# If a command is issued that can’t be executed as a normal command and the command is the name of a directory, automatically cd to that directory.
## cd with just c is simpler, there's no need to do this.
# unsetopt auto_cd

# Exchanges the meanings of ‘+’ and ‘-’ when used with a number to specify a directory in the stack
## `cd -3` goes back three directories in the cd stack. I do this because `cd -<n>` matches `git checkout @{-<n>}` better than `cd +<n>` does
# setopt pushd_minus

# Resolve symbolic links to their true values when changing directory. This also has the effect of CHASE_DOTS, i.e. a ‘..’ path segment will be treated as referring to the physical parent, even if the preceding path segment is a symbolic link.
## PROS: You always know your real position in the file system. This is only for interactive (not scripts).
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
# unsetopt flow_control


# Prompt
# ======
# https://zsh.sourceforge.io/Doc/Release/Options.html#Prompting
# set, parameter expansion, command substitution and arithmetic expansion are performed in prompts. Substitutions within prompts do not affect the command status.
# unsetopt prompt_subst



# Completions (zstyle)
# ====================
# Command completions (using tab) and logic
# zsh.sourceforge.io/Doc/Release/Options.html#Completion
# Add a custom completions directory to fpath
# --------------------
## Disable all completion options and rebuild slowly

# If a completion is performed with the cursor within a word, and a full completion is inserted, the cursor is moved to the end of the word.
# setopt always_to_end

# If unset, the cursor is set to the end of the word if completion is started. Otherwise it stays there and completion is done from both ends.
# setopt complete_in_word

# Automatically use menu completion after the second consecutive request for completion, for example by pressing the tab key repeatedly. This option is overridden by MENU_COMPLETE.
# setopt auto_menu

# On an ambiguous completion, instead of listing possibilities or beeping, insert the first match immediately. This option overrides AUTO_MENU.  Unset to unblock auto_menu
# unsetopt menu_complete

# Make globbing case insesitive
# setopt nocaseglob

# Enables extended globbing support
# setopt extended_glob


# Matcher Lists
# -------------
# Regexes to assist in globbing and tab completions

# Upper/lower case & hyphen/underscore insensitive completions
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}'


# Fpath - Functions and completions
# --------------------------------
# stock completions
fpath=($FILES/usr/share/zsh $fpath)

# bash completions
#fpath=($FILES/usr/share/bash-completion/completions $fpath)

# zsh-users/zsh-completions
fpath=($Z/plugins/zsh-completions/src $fpath)

# Custom completions
fpath=($Z/completions $fpath)

# Load the new zsh completion system
autoload -Uz compinit; compinit


# Load the advanced run-help function
autoload -Uz run-help



# Plugins (Antigen)
# =================
# Aliases, plugins & functions that extend zsh's capabilities

# load antigen
source $Z/plugins/zsh-users/antigen/antigen.zsh

# uae the oh my zsh library of plugins
antigen use oh-my-zsh

# load command notnfound from oj my zsh
antigen bundle command-not-found

# load all the zsh-users repos
antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-autosuggestions
antigen bundle zsh-users/zsh-history-substring-search
antigen bundle zsh-users/zsh-completions

# Tell Antigen that you're done.
antigen apply


# Aliases
# -------
# Load the aliases file
source $Z/aliases.zsh

# Functions
# ---------
# functions that are too small to be plugins, but too complex to be aliases or plugins in development
source $Z/functions.zsh


# Plugins
# -------
# Plugins are added via the `plugins` array as github user/repo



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
THEMES=$DOTFILES/oh-my-posh/themes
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
