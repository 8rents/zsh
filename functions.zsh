# ZSH Functions file
# ==================
# This here is the place to add new functions to zsh that are not ready to be, or do not require being added as an entire plugin or are too big to be an alias. This that special place in between.

# List and Edit aliases
# ====================

# List aliases
lalias(){
  eza -1 $Z/aliases
}
# edit an alias
ealias(){
  d=$Z/aliases
  if [[ -n $1 ]]; then
    if [[ -f $d/$1.zsh ]]; then
      $EDITOR $d/$1.zsh
    else
      echo "That's not an alias"
      echo "Pick one from here"
      eza -1 $d
    fi
  else
    echo "edit which alias?"
    echo "(you don't need to type .zsh)"
    echo "----------------------------"
    eza -1 $d
  fi
}


# Encrypt file
# ============
# Simple function to symetrically encrypt a file or folder using pgp. Errors if no argument is provided.
encrypt() {
  if [ -z $1 ]; then
    echo "\n\
You need to name a file or folder u silly billy... \n\
\n\
  encrypt myfile.txt \n\
like this ^ \n\
                ...k\n\
                       thx\n\
                            &\n\
                                bye!"
  else
    gpg -a --symmetric --cipher-algo AES256 $1
  fi
}


# Change Termux Color Scheme
# ==========================
# Function to select a color scheme from .termux/colors folder, apply it, reload termux, clear the console, run neofetch and long list folder with eza for a good preview
termux-change-colors() {
  if [[ -z "$1" ]]; then
    echo "Error: The first argument is not set or is empty!"
    ls -1
    exit 1
  fi

 cd $HOME/dotfiles/termux && \
 rm colors.properties && \
 ln -s colors/custom/$1 colors.properties && \
 termux-reload-settings && \
 clear && \
 neofetch && \
 lll
}


# New markdown file template
# ==========================
# default name: README.md
# default path: current directory
# can over ride path and name by passing argument
# If copying the template went without error,
# Then Open created file in the shells defined text editor
tpl-md(){
  FILE=${1:-README.md}
  cp -v $HOME/templates/md/README.md $FILE && $EDITOR $FILE
}

# New todo list to current directory
# ==================================
# can not override path or name
tpl-todo() {
  cp -v $HOME/templates/md/TODO.md . && $EDITOR TODO.md
}

# Changelog entry
# ================
# Open changelog entry template in read only
# open projects changelog in 2nd buffer
# or!
# Have chiiangelog header / footer file
# prepend entry template onto changelog body
# prepend header
# append footer
tpl-changelog_entry() {
  # cp -v $HOME/templates/md/TODO.md . && $EDITOR TODO.md
}

# Copy Project template
# =====================
# default name: project
# default location: current directory
tpl-project() {
  cp -rv ~/templates/md/project ${1:-.}
}

readme-populate-all-directories-south-of-here(){
  for d in ./**/*(/); do
    cp -n $HOME/templates/md/README.md "$d";
  done
}

# take: mkdir -pv & cd
# =====================

# Create a directory and cd into it immediately
take() {
  mkdir -p -- "$1" && cd -- "$1"
}


# mk
# ===
# touch & mkdir had a baby
# make dir if: ends with / or has no file extension
# make file if: doesnt end with / or has extension
mk() {

}


# del
# ===
# Move items to ~/trash
del() {

}

# trash: dumpster love
# ====================
# tools for working with the garbage can of the 21st century
# trash contains yaml file with original paths of all files
# config & yaml in dotfiles/trash
# trash can in xdg_data_home/trash

# -d, --delete <files>
# -e, --empty - empty trash - deletes all contents of ~/trash/*
# -l, --list - list contents of trash
# -r, --restore <file(s)> - restore selected files
# -t, --tree - list all contents in tree format
trash() {

}



# Git
# ====

# Custom gh clone commands to avoid typing the full url every clone
function ghcl() {
  if [[ -n $1 ]];then
  g cl https://github.com/$1
  fi
}
# 8rents personal repos
function ghcl8() {
  if [[ -n $1 ]];then
  git clone https://github.com/8rents/$1
  fi
}

# List Opus Albums
# ----------------
# in sdcard/music/library/opusl


function albumlist() {
  D=$(basename $(dirname $PWD))
  n="$1:-$D.md"
  f="~/backup/${n}"
  echo -e "# $(basename $(dirname $PWD))\n\n## List of Albums\n\nArtist | Album\n--:|:--" >> $f
  find "$MUSIC/Library/Opus" -mindepth 2 -maxdepth 2 -type d | sed 's|^\./||' | sed 's;/; | ;g' >> $f
  echo "\n---\n\n__Created:__ $(date)" >> $f
}

