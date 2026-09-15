# zsh aliases
# ===========

# Reload Zsh
alias rl="exec zsh"

# Edit zsh environment file
alias zenv="$EDITOR $Z/env.zsh"

# Edit zsh config
alias zrc="$EDITOR $Z/rc.zsh"

# Edit all zsh startup files
alias zconf="$EDITOR $Z/{aliases/zsh,logout,login,profile,rc,env}.zsh"

# Remove the basic man alias if it exists
unalias run-help 2>/dev/null

# Map the standard 'help' command to 'run-help'
alias help="run-help"