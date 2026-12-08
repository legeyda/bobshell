

shelduck import ../result/set.sh
shelduck import ../result/insert.sh
shelduck import ../result/shift.sh
shelduck import ../cli/setup.sh
shelduck import ../cli/parse.sh
shelduck import ../cli/clear.sh

shelduck import ../git/dirty_hash.sh
shelduck import ../git/branch.sh
shelduck import ../git/tags.sh

shelduck import ../str/prefix.sh


bobshell_cli_setup bobshell_dev_version_cli --flag --var=_bobshell_dev_version__allow_snapshot  s allow-snapshot
bobshell_cli_setup bobshell_dev_version_cli --flag --var=_bobshell_dev_version__allow_dirty  d allow-dirty

# fun: bobshell_dev_version --allow-snapshot
# res: true 1.0.2
#      true main-snapshot
#      true 1.0.0+dirty.123321
bobshell_dev_version() {
	bobshell_cli_parse bobshell_dev_version_cli "$@"
	shift "$bobshell_cli_shift"

	# check dirty and calc hash
	bobshell_git_dirty_hash
	if ! bobshell_result_check _bobshell_dev_version__dirty; then
		bobshell_cli_clear bobshell_dev_version_cli
		bobshell_result_insert 2 'bobshell_dev_version: hashing changes failed:'
		bobshell_result_apply bobshell_dev_version_result
		return
	fi
	if [ -n "$_bobshell_dev_version__dirty" ]; then
		if [ true != "$_bobshell_dev_version__allow_dirty" ]; then
			bobshell_dev_version_result false 'repo is dirty, which is not allowed (use --allow-dirty to ignore)'
			return
		fi
		_bobshell_dev_version__dirty="+dirty.$_bobshell_dev_version__dirty"
	fi


	# core version
	# release, if present
	_bobshell_dev_version__result=
	bobshell_git_tags # all tags
	if bobshell_result_check && [ "$bobshell_result_size" -ge 2 ]; then
		bobshell_result_shift
		bobshell_result_apply bobshell_dev_version_tags # unique v*-tag
		if bobshell_result_check; then
			if [ "$bobshell_result_size" -eq 2 ]; then
				_bobshell_dev_version__result=$bobshell_result_2
				bobshell_dev_version_check_pre "$_bobshell_dev_version__result"
				if ! bobshell_result_check; then
					bobshell_result_apply bobshell_dev_version_result
					return
				fi
			elif [ "$bobshell_result_size" -gt 2 ]; then
				bobshell_dev_version_result false 'duplicate tags'
				return
			fi
		fi
	fi

	# snapshot, if needed and allowed
	if [ -z "$_bobshell_dev_version__result" ]; then
		bobshell_git_branch
		if ! bobshell_result_check _bobshell_dev_version__result; then
			bobshell_dev_version_result false 'no git branch'
			return
		fi
		bobshell_remove_prefix "$_bobshell_dev_version__result" release/ _bobshell_dev_version__result || true
		bobshell_str_match "$_bobshell_dev_version__result" '*-*'
		if ! bobshell_result_check; then
			_bobshell_dev_version__result="$_bobshell_dev_version__result-SNAPSHOT"
		fi
	fi

	# check if snapshot
	bobshell_dev_version_check_pre "$_bobshell_dev_version__result"
	if ! bobshell_result_check; then
		bobshell_result_apply bobshell_dev_version_result
		return
	fi

	bobshell_dev_version_result true "$_bobshell_dev_version__result$_bobshell_dev_version__dirty"
}

bobshell_dev_version_result() {
	bobshell_cli_clear bobshell_dev_version_cli
	unset _bobshell_dev_version__result _bobshell_dev_version__snapshot _bobshell_dev_version__dirty
	bobshell_result_set "$@"
}

bobshell_dev_version_tags() {
	for _bobshell_dev_version_tags__item; do
		shift
		if [ -z "$_bobshell_dev_version_tags__item" ]; then
			continue
		fi
		bobshell_str_match "$_bobshell_dev_version_tags__item" 'v*'
		if ! bobshell_result_check; then
			continue
		fi
		# todo check semver pattern
		bobshell_str_prefix "$_bobshell_dev_version_tags__item" v
		bobshell_result_assert _bobshell_dev_version_tags__item
		set -- "$@" "$_bobshell_dev_version_tags__item"
	done
	unset _bobshell_dev_version_tags__item
	bobshell_result_set true "$@"
}

bobshell_dev_version_check_pre() {
	if [ true != "$_bobshell_dev_version__allow_snapshot" ]; then
		bobshell_str_match "$1" '*-*'
		if bobshell_result_check; then
			bobshell_result_set_2 false "version $1 is pre-release (snapshot) which is not allowed (or use --allow-snapshot)"
			return
		fi
	fi
	bobshell_result_set_1 true
}
