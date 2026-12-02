# rsync aliases
# =============
# Using rsyncy (in bin) instead of rsync. rsync with a progress bar
# Each type of merge has a mirror counterpart & each commamd has a test

# log file
RS_LOG=$DOTFILES/rsync/transfer.log

# merge basis
# -----------
# based on times and sizes.
# Mirror is the same as merge except with delete enabled

alias merge="\
rsyncy\
 --recursive\
 --update\
 --human-readable\
 --info=ALL1\
 --log-file=${RS_LOG}"
alias merge_test="merge --list-only"

# mirror
# ------
# deletes files not on sender  [based on merge]
alias mirror="merge --delete-after"
alias mirror_test="mirror --list-only"


# merge with meta info
# --------------------
# attempts to copy perms, owner, group, devices, specials
alias merge_wmeta="\
merge\
 --perms\
 --hard-links\
 --links\
 --devices\
 --specials"
alias merge_wmeta_test="merge_wmeta --list-only"

# mirror with file meta info
alias mirror_wmeta="merge_wmeta --delete-after"
alias mirror_wmeta_test="mirror_wmeta --list-only"

# Compare by Checksum
# -------------------
# checksum is merge using hash instead of modification times
alias merge_checksum="merge --checksum"
alias merge_checksum_test="merge_checksum --list-only"

# mirror checksum
alias mirror_checksum="merge_checksum --delete-after"
alias mirror_checksum_test="mirror_checksum --list-only"


# Copy directories only
# ---------------------
# Only copy directories and their structure
alias merge_only_dirs="merge\
 --include=\"*/\"\
 --exclude=\"*\""
alias merge_only_dirs_test="merge_only_dirs --list-only"

# Mirror directories only
alias mirror_only_dirs="merge_only_dirs --delete-after"
alias mirror_only_dirs_test="mirror_only_dirs --list-only"


# Notable Options
# ---------------
# --update					# Skip newer files
# --partial					# Allow partial transfers
# --preallocate				# Preallocates space for new files
# --recursive				# copy sub-directories
# --times					# try to copy timestamps
# --human-readable			# human readable file sizes
# --info=ALL1				# transfer stats
# --itemize-changes			# show each change
# --log-file=${RS_LOG}"		# set log file
# --dry-run					# simulate transfer but don't copy
# --list-changes			# list changes, but don't copy
