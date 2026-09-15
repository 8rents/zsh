# 3 zshrc (rc.zsh)
# ================
# ZSH User Run Commands for Android. The rc file is sourced for interactive instances of zsh and the most common file to add configuration options to. It differs from `zprofile` only in that it is called before `zlogin`. Otherwise zprofile (profile.zsh) and zshrc (rc.zsh) address the same instance types. `zshrc` values trump `zprofile` values becauae it is called after zprofile. zshrc however is called before zlogin (login.zsh)

# Sourced 4th after zshenv, zprofile and zlogin

# - [x] Interactive (User enter commands in the terminal)
# - [ ] Login (The default shell for the terminal)

# Updated: May 22nd 2026 @ 12:43pm PST

# Sections (Line Number)
# ----------------------
# Paths (22)
# History (32)
# Completions (48)
# Changing Directories (80)
# zsh line editor (96)
# Input (109)
# Aliases & Plugins (129)
# Startup Commands (140)
# Further Reading (168)


# Paths
# -----
# Exported paths. Most of these are defined in zshenv. The ones found here only apply to interactive sessions (an actaual terminal window as opposed to a script)

# Path environmental variable
# ----—----------------------
# files or shell scripts that are in directories included in $PATH can be called from any directory as if user is currently in that directory. Scripts do not need to be preceeded with ./ when being called.
export PATH="$PATH:$HOME/bin"


# History
# -------
# Tracks history of user commands in interactive terminal sessions
# Docs: zsh.sourceforge.io/Doc/Release/Options.html#History


# Completions (zstyle)
# ====================
# Command completions (using tab) and logic
# zsh.sourceforge.io/Doc/Release/Options.html#Completion


# Matcher Lists
# -------------

# Case insensitive completion (Uppercase and lowercase match each other)
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Hyphens and Underscores insensitive comoletion. Each completes the other.
zstyle ':completion:*' matcher-list 'm:{-_}={_-}'



# Changing Directories
# ====================
# zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories



# ZLE (ZSH Line Editor)
# =====================
# https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html
# run-help is like man for builtin. run-help is normally aliased to man. so remove the alias (if there was no alias, suppress the error output)



# Input
# =====
# https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput




# Prompt
# ======
# https://zsh.sourceforge.io/Doc/Release/Options.html#Prompting

# set, parameter expansion, command substitution and arithmetic expansion are performed in prompts. Substitutions within prompts do not affect the command status.
unsetopt prompt_subst


# Aliases & Libraries
# ===================
# These extend the capabilities of zsh in area specific ways. Alias and libraries that I didnt personally write or maintain outside of this zsh config should be imported as git sub modules and then added to the corrisponding index fi



# Load functions file
# -------------------
# functions that are too small to be plugins, but too complex to be aliases




# Start up commands
# =================
# Comds that will run when a new terminal is openedtermux-reload-settings


# tmux
# ----
# Create a tmux instance if there is not one already


# oh my posh
# --—-------
# prompt engine

# theme folder


# oh my posh theme to load
# ~~~~~~~~~~~~~~~~~~~~~~~~

# default
eval "$(oh-my-posh init zsh)"

# premade tokyo theme
eval "$(oh-my-posh init zsh --config $themes/lib/tokyo.omp.json)"



# Neofetch
# --------
# Show system info



# Links
# =====
# - [Git Repo](https://github.con/8rents/zsh/tree/android)
# - [Source of Comments](https://zsh.sourceforge.io/Guide/zshguide02.html)