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