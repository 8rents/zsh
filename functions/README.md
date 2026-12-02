# ZSH Functions

> *For aliases that are too large to be one liners or need to take args*

---

## In this doc

- [Aliases vs Finctions Best Practices](#aliases-va-functions-best-practices)
- [How to Write a ZSH Function](#how-to-write-a-zsh-function)

## Aliases vs Functions Best Practices

- It's generally best practice to not put aliases in function files and vicea versa

### Make an Alias instead of a function

- If it can be a quick one liner
- Doesn't need to take args like `$1`

---

## Loading zsh functions

The function directory should be included in the fpath.

```
fpath=($Z/functions $fpath)
```

Now all the functions you add into this folder are going to autoload

## How to write zsh functions

1. To make a new function, create a new file in the `$Z/functions` directory. __Name the file the name of the function__. Do not add an extension.
2. You do not need a shebang or to declare the function. __Write only the body of the function inside the file__.


### Example Function `take`

Let's implement the classic `take` function. This function creates an entire path if it does't exist and then automagically changes directory to that new path.


```
touch $Z/functions/take

edit $Z/functions/take
```

*inside functions/take*

```
if [[ -n $1 || -e $1 ]]; then
  echo "
You need to specify a path to make and take!
--------------------------------------------

Usage:

take path/to/make/and/take

--------------------------------------------

The above commamd creates the directory

"path/to/make/and/take"

and then changes to that directory
"
fi
mkdir -p $1 && cd $1
```