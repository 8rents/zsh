# Eza Aliases & Functions


- __Author:__ Brenton Holiday
- __GitHub:__ <https://github.com/8rents/zsh/aliases/eza.zsh>


> *A long time ago a sage told me that the  basic linux commands neewr got redone or updatesd because  they  had reached perfection long ago and any changes would be back pedaling I thinok thats'a stupidth g to say.*

---

## About

Improving eza, the modern ls replacement. Each of these aliases inherits the values of the previous one, ultimately crafting the perfect set of defaults to list the fuck out of ur filez,.


### Alias Types

1. __Regular Lists__ [`l`,`la`,`ll`,`lll`] - These are the normal lists you will want to see in various levels of detail. Here are the 4 basic levels.
   - `l` - a simple one line per item list (also shows file icons)
   - `la` - Just like `l`, but shows hidden files aswell,
   - `ll` - Shows hidden files, file & directory sizes and a relative last modded time
   - `lll` - Detailed lists, Iso modification times, octal permissions
2. __Tree Lists__ [lt,llt,lllt[2,3,4]] - Building on the 4 levels of regular lists by adding a `t` for tree.
    - (ex. `ex. lltló`no suffix number it will show all sub directories in tree format
    - Adding a number after the `t` restricts the level of sub-directory recurssion.
3. __Times Lists__ [`ltime`,`lltime`,`llltime`] - Times lists show all file timestamps in various formats.


### Building `eza` Aliases using inheritence

Each of these aliases relies on the previous defined one to inherit or override values.

#### Regular Lists

These are the normal lists that other lists are built off of.

##### `l` Simple oneline list (eza basis)

```
alias l="eza\
 --oneline\
 --classify\
 --icons\
 --group-directories-first\
 --sort=type\
 --no-quotes\
 --color-scale all\
 --color-scale-mode=gradient\
 --ignore-glob=\".git|node_modules\""
```

##### `la` simple list + hidden folders (inherits la)

```
alias la="l\
 --almost-all"
```

##### `ll` Med list (with hidden files and sizes)

```
alias ll="la\
 --long\
 --total-size\
 --git\
 --no-user\
 --smart-group\
 --no-permissions\
 --time-style=relative"
```

##### high detail list (inherits la)

```
ali]as lll="la\
 --long\
 --total-size\
 --header\
 --git\
 --smart-group\
 --modified\
 --no-permissions\
 --octal-permissions\
 --time-style=iso"
```

#### Times Lists

Built from regular lists. These lists show file time stamps in detail.

##### simple times list

```
alias ltime="la\
 --header\
 --long\
 --no-user\
 --smart-group\
 --no-permissions\
 --no-filesize\
 --modified\
 --accessed\
 --changed\
 --time-style=relative"
```

##### med detailed times

```
alias lltime="ltime\
 --time-style=iso"
```

##### High detail time lists

```
alias llltime="ltime\
 --time-style=long-iso"
```


#### Trees lists

- __`t`__ - Sharing the same syntax as regular lists, by adding a `t` at the end of the command it will display all sub-directories below the current directory at max depth.
- __`<number(2-4)>`__ - By adding a number (2-4) after the `t` you limit the number of directories the parser.

##### tree form @ max depth

__simple tree__

```
alias lt="l --tree"
```

__medium detail tree__

```
alias llt="ll --tree"
```

___high detailed tree__

```
alias lllt="lll --tree"
```

##### Trees @ varying depths

these inherit from the trees @ max depths

###### Simple Lists Lvl 2-4

```
#short
alias lt2="lt --level 2"
alias lt3="lt --level 3"
alias lt4="lt --level 4"

# medium
alias llt2="llt --level 2"
alias llt3="llt --level 3"
alias llt4="llt --level 4"

# Detail
alias lllt2="lllt --level 2"
alias lllt3="lllt --level 3"
alias lllt4="lllt --level 4"
```


### Notable Options

The following are the options that are used in this functions and aliases file

#### Simple Ass Lists flags

One line peritem

- `--oneline` - one item per line
- `--classify` - show hints as to type
- `--icons` - diaplay icons in list
- `--group-directories-first` -  put directories first
- `--sort=type`	- sort by type
- `--no-quotes` - Don't quote names
- `--color-scale all` - Gradient colorong for all values
- `--color-scal_e-mode=gradient` - Gradient color scale
- `--ignore-glob` - File names to ignore


###### Detail lists

- `--almost-all` - show hidden files
- `--long` - detailed lists
- `--total-size` - show size for folders
- `-git` - show git info
- `--smart-group` -	 only show group if differwnt than name
- `--time-style=relative` -	 last week, yesterday
- `--time-style=long-iso` - year-mo-da hr:mi:se
- `--octal-permissions` - show permissons in 3 digits


## Eza Functions


### auto eza after cd

 Immediately after changing directory with cd or other, eza will run listing the contents of the folder and displaying its name. if eza isnt installed ls will be subsituted. if the folder has more than 50 items it will display in compact grid view


```
autoload -U add-zsh-hook
eza_after_cd() {
    # Check for eza, If eza isn't installed run `ls -la` and exit
    if ! command -$v eza &> /dev/null; then
        # clear
        print -P "\n%F{blue}📂 %~%f"
        ls -la
        return 0
    fi

    # Set Max items for regular ls view
    local max_items=50

  	# Define item count to count directory items 
    local item_count

    # Count items in directory (excluding .git and node_modules)
    item_count=$(ls -1A 2>/dev/null | grep -vE '^(\.git|node_modules)$' | wc -l)

    # Optionally Clear the terminal screen
    # clear

    # Print the current directory path (Zsh %~ format shows ~ for $home)
    print -P "\n%F{cyan}📁 Current Directory: %B%~%b%f"

	# If the directory contains more than max_items then:
	# Use Compact grid view for large directories
    if [ "$item_count" -gt "$max_items" ]; then

        # echo "⚠️  Large directory ($item_count items) -> Compact Grid View"
        # Simple ass list in grid view for large directories
        eza \
          --grid \
          --icons \
          --group-directories-first \
          --no-quotes \
          --sort=type \
          --ignore-glob=".git|node_modules"

    # Otherwise show simple list w/ each item on it's own line
    else

        # Simple ass list  on 1 line
        eza \
         --oneline \
         --icons \
         --group-dirrectories-first \
         --no-quotes \
         --sort=type \
         --ignore-glob=".git|node_modules"
    fi
}
add-zsh-hook chpwd eza_after_cd
```

---


## To Do List

- [ ] Try to add expanded header to all directpry lists.



### Complete

*Nuffin Yet...*

---

## Notes

### Directory statistics

Show above various direcrory lists like `cd`, `l` or `ll`

When querying a directories contents the first thing to dispay is:



#### Short Example

The following is a prototype of a statistics directory header for directories containing less than 50 items

__Running: `l --stats`__

```bash
Termux Home
================
23 items | 2.5MB
----------------
4D | 5F | 2H |4S
----------------
M@2026-10-12@10
----------------
```

#### Long Example

The following is a prototype of a statistics directory header for directories containing more than 50 items, or folders that need a wider display using more terminal columns

__Running: `ll -stats` or `l --stats-long`__

```bash
Termux Home [ 53 items | 12.5MB ]
================================
Modified @ 2026-10-12 @ 10:12PM
--------------------------------
- 14 Directories
- 25 Files
- 5 Hidden (dotfiles)
- 2 Shortcuts
--------------------------------
```

#### Conditionals

Cause the display shouldn't always be thr same...

##### Grid display

__IF:__ *wc -l > 50*; `eza --grid`

##### List display

__IF:__ *wc -l < 50*, `eza --oneline`