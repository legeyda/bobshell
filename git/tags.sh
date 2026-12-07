
shelduck import ../result/set.sh
shelduck import ../result/append.sh
shelduck import ../result/check.sh
shelduck import ../str/split_v3.sh

bobshell_git_tags() {
	if [ $# -gt 0 ]; then
		bobshell_die 'bobshell_git_tags: arguments not supported'
	fi
	if _bobshell_dev_tags__input=$(git tag --points-at=HEAD --sort=version:refname 2>&1); then
		set -- true
		while [ -n "$_bobshell_dev_tags__input" ]; do
			bobshell_str_split_v3 "$_bobshell_dev_tags__input" "$bobshell_newline"
			if ! bobshell_result_check _bobshell_dev_tags__line _bobshell_dev_tags__input; then
				_bobshell_dev_tags__line="$_bobshell_dev_tags__input"
				_bobshell_dev_tags__input=
			fi
			if [ -z "$_bobshell_dev_tags__line" ]; then
				continue
			fi
			set -- "$@" "$_bobshell_dev_tags__line"
		done
		unset _bobshell_dev_tags__input _bobshell_dev_tags__line
	else
		set -- false "bobshell_dev_tag: call git failed: $_bobshell_dev_tags__input"
	fi
	unset _bobshell_dev_tags__input
	bobshell_result_set "$@"
}
