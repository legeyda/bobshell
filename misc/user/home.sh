
shelduck import ../../base/has_cmd.sh
shelduck import ./id.sh
shelduck import ./name.sh
shelduck import ../../result/set.sh

bobshell_user_home() {

	if [ -n "${HOME:-}" ]; then
		bobshell_result_set true "$HOME"
		return
	fi

	# nss db
	bobshell_user_name
	if bobshell_result_check _bobshell_user_home && bobshell_has_cmd getent; then
		_bobshell_user_home=$(getent passwd "$_bobshell_user_home" 2>/dev/null)
		_bobshell_user_home=$(printf %s "$_bobshell_user_home" | cut -d: -f6)
		if [ -n "$_bobshell_user_home" ]; then
			bobshell_result_set true "$_bobshell_user_home"
			unset _bobshell_user_home
			return
		fi
		unset _bobshell_user_home
	fi

	# fallback to parsing /etc/passwd directly
	if [ -r /etc/passwd ]; then
		bobshell_user_id
		if bobshell_result_check _bobshell_user_home; then
			_bobshell_user_home=$(awk -F: -v uid="$_bobshell_user_home" '$3 == uid { print $6; exit }' /etc/passwd)
			if [ -n "$_bobshell_user_home" ]; then
				bobshell_result_set_2 true "$_bobshell_user_home"
				unset _bobshell_user_home
				return
			fi
			unset _bobshell_user_home
		fi
	fi

	bobshell_result_set_1 false
}
