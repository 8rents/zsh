# Audio Aliases
# =============
#
# flac library
# export FLACS="$ANDROID/Media/Audio/Music/Library/flac"

# Finds all flac files in music library flac folder
# Abstract this command into a function with variable location and LAME sertings
# alias flac2lame='find "$FLACS" -name "*.flac" -print0 | xargs -0 flac2mp3-v2'

# Prints list of backed up albums
# by listing all folders exactly 2 levels deep from wd
alias listalbums="find -mindepth 2 -maxdepth 2 -type d | sed 's|^\./||' | sed 's|/| - |g'"


# Rewrite the flac2mp3 scripts

alias cflac2dirs="$EDITOR $DOTFILES/flac2dirs/config.yml"
alias cflac2opus="$EDITOR $DOTFILES/flac2opus/config.yml"

alias check_music_processing="clear; lt2 ~/sdcard/Music/Processing/"

alias opus_no_opus_files_show="find $MUSIC/Library/Opus -type f ! -iname '*.opus' -print0"
alias nonopusfiles_size="find $MUSIC/Library/Opus -type f ! -iname '*.opus' -print0 | xargs -0 du -hc"