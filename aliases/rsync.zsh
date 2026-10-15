# rsync
# =====

# Excludes, Blacklists & Whitelists
# ---------------------------------
# For any exludes first set the environment variable `RS_EXCLUDE`. Values are wrapped in double quotes and each value single quoted and comma separated.

# Blacklist - Exclude / file by name / by extension
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The following excludes all .log files and files named TODO.md
# RS_EXCLUDE="'TODO.md','*.log'"

# Whitelist - Only Allow / file by name / by extension
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The following first excludes all files. No files copied.
# Then specifically allows only .log files and files named TODO.md
# RS_EXCLUDE="'*'"
# RS_INCLUDE="'TODO.md','*.log'"



# Command Lingo
# --------------

# rs, rsyncy
# ~~~~~~~~~~
# rs - rsync with all basic desired options and a progress bar (rsyncy)
# ___________________

# Backup Types
# ~~~~~~~~~~~~
# merge - copies but doesn't delete from "dest"
# mirror - makes "dest" same as "source"
# checksum - use checksum comparison instead of modification times and size
#_____________________

# File Meta Attributes
# ~~~~~~~~~~~~~~~~~~~~
# perms - keeps permissions
# times - keeps create and modify times
# meta - keeps both permissions and times
# ___________________

# testing
# ~~~~~~~
# test - Test functions. All functions that end in test execute the same function that doesn't end in -test, but does not affect any files. Only reports what the results would be.


RS_INCLUDE=""
RS_EXCLUDE=""
# RS_EXCLUDE="'TODO.md','README.md'"
RS_LOG=$HOME/logs/rsync.log

# rs
# -----------------
# rsyncy - an rsync wrapper woth a progress bar and all the correct options enabled by default
# - recurse into directories
# - file comparison: times
# reporting: - progress bar, human readable, itemize changes
# logging: ~/logs/rsync.log

alias rs="\
rsyncy \
 --recursive \
 --compress \
 --update \
 --partial \
 --preallocate \
 --itemize-changes \
 --human-readable \
 --log-file=${RS_LOG} \
 --exclude={${RS_EXCLUDE}} \
 --include={${RS_INCLUDE}} \
"


# merge
# -----
# Copies, but doesn't delete from destinationzk
alias rs_merge="rs"
alias rs_merge_test="rs_merge --dry-run"
alias rs_merge_checksum="rs_merge --checksum"
alias rs_merge_checksum_test="rs_merge_checksum --dry-run"
alias rs_merge_perms="rs_merge --perms"
alias rs_merge_perms_test="rs_merge_perms --dry-run"
alias rs_merge_perms_checksum="rs_merge_perms --checksum"
alias rs_merge_perms_checksum_test="rs_merge_perms_checksum --dry-run"
alias rs_merge_times="rs_merge --times"
alias rs_merge_times_test="rs_merge_times --dry-run"
alias rs_merge_times_checksum="rs_merge_times --checksum"
alias rs_merge_times_checksum_test="rs_merge_times_checksum --dry-run"
alias rs_merge_meta="rs_merge --times --perms"
alias rs_merge_meta_test="rs_merge_meta --dry-run"
alias rs_merge_meta_checksum="rs_merge_meta --checksum"
alias rs_merge_meta_checksum_test="rs_merge_meta_checksum --dry-run"


# rsync mirror/archive
# -------------------
# files deleted from source will be deleted from dest

alias rs_mirror="rs \
  --delete \
"
alias rs_mirror_test="rs_mirror --dry-run"
alias rs_mirror_checksum="rs_mirror --checksum"
alias rs_mirror_checksum_test="rs_mirror_checksum --dry-run"
alias rs_mirror_perms="rs_mirror --perms"
alias rs_mirror_perms_test="rs_mirror_perms --dry-run"
alias rs_mirror_perms_checksum="rs_mirror_perms --checksum"
alias rs_mirror_perms_checksum_test="rs_mirror_perms_checksum --dry-run"
alias rs_mirror_times="rs_mirror --times"
alias rs_mirror_times_test="rs_mirror_times --dry-run"
alias rs_mirror_times_checksum="rs_mirror_times --checksum"
alias rs_mirror_times_checksum_test="rs_mirror_times_checksum --dry-run"
alias rs_mirror_meta="rs_mirror --times --perms"
alias rs_mirror_meta_test="rs_mirror_meta --dry-run"
alias rs_mirror_meta_checksum="rs_mirror_meta --checksum"
alias rs_mirror_meta_checksum_test="rs_mirror_meta_checksum --dry-run"


# helpful options
# ~~~~~~~~~~~~~~~
# --archive
# --human-readable - human readable output
# --update - skip files that are newer on the recieving side
# --checksum - compare by checksum (instead of time/size)
# --partial - allow partial transfers
# --preallocate - pre-allocate space for transfers
# --progress - show progress during transfer

# unused options
# --verbose - verbose reporting
# --itemize-changes - print a list of changes when done
# --info=ALL4 - display all stats on completion
# --log-file=$HOME/logs/rsync.log - Produce log file in ~/logs/
# --exclude={$RS_EXCLUDE} - Exclude the comma separated variable RS_EXCLUDE

