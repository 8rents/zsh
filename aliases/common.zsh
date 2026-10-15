# Common
# ======
# Common & miscelanious aliases

# cd
alias c="cd"

# git
alias g="git"

# nano
alias n="nano"

# vim
alias v="nvim"

# tail
log(){
  tail -f $1 | bat --paging=never -l log
}
logs(){
  echo "log files in: ~/logs/"
  echo "_____________________"
select log in ~/logs/*; do
    if [ -n "$log" ]; then
        tail -f $log | bat --paging=never -l log
        break
    else
        echo "Invalid selection. Try again."
    fi
done

}