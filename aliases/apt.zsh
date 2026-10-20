# apt
# ===
# Apt package manager aliases

# install package(s)
alias ai="apt update; apt install -y"

# get info about a packages
alias ainfo="apt info"

# search for package
alias as="apt search"

# full system upgrade
alias aup="apt update; apt full-upgrade -y"
alias afu="aup"

# uninstall package & deps
alias ap="apt purge -y"
aui="ap"