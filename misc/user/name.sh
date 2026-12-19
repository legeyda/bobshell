shelduck import ../../result/set.sh



bobshell_user_name() {
# ensure cache
	if ! bobshell_isset _bobshell_user_name; then
		if bobshell_result_2=$(id -un 2>/dev/null); then
			_bobshell_user_name="$bobshell_result_2"
		elif bobshell_result_2=$(whoami 2>/dev/null); then
			_bobshell_user_name="$bobshell_result_2"
		else
			_bobshell_user_name=
		fi
	fi

	# return cached
	if [ -n "$_bobshell_user_name" ]; then
		bobshell_result_set_2 true "$_bobshell_user_name"
	else
		bobshell_result_set_1 false
	fi


}
