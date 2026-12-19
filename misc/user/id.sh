
shelduck import ../../base/isset.sh
shelduck import ../../result/set.sh

bobshell_user_id() {
	# ensure cache
	if ! bobshell_isset _bobshell_user_id; then
		if bobshell_isset EUID; then
			_bobshell_user_id=$EUID
		elif ! _bobshell_user_id=$(id -u 2>/dev/null); then
			_bobshell_user_id=
		fi
	fi

	# return cached
	if [ -n "$_bobshell_user_id" ]; then
		bobshell_result_set_2 true "$_bobshell_user_id"
	else
		bobshell_result_set_1 false
	fi
}
