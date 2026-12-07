
shelduck import ../result/set.sh

bobshell_dev_dirty_hash() {
	if ! _bobshell_dev_dirty_hash__st="$(git status --porcelain 2>&1)"; then
		bobshell_result_set_2 false "bobshell_dev_dirty_hash: error calling git (not a git repo? git not installed?): $_bobshell_dev_dirty_hash__st"
		unset _bobshell_dev_dirty_hash__st
		return
	fi

	if [ -z "$_bobshell_dev_dirty_hash__st" ]; then
		bobshell_result_set_2 true ''
		unset _bobshell_dev_dirty_hash__st
		return
	fi
	unset _bobshell_dev_dirty_hash__st


	_bobshell_dev_dirty_hash__tmp=$(mktemp)
    cp "$(git rev-parse --git-path index)" "$_bobshell_dev_dirty_hash__tmp"
    GIT_INDEX_FILE="$_bobshell_dev_dirty_hash__tmp" git add -A
    _bobshell_dev_dirty_hash__res=$(GIT_INDEX_FILE="$_bobshell_dev_dirty_hash__tmp" git write-tree | cut -c1-8)
    rm -f "$_bobshell_dev_dirty_hash__tmp"
    unset _bobshell_dev_dirty_hash__tmp

    bobshell_result_set true "$_bobshell_dev_dirty_hash__res"
    unset _bobshell_dev_dirty_hash__res
}
