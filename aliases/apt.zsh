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