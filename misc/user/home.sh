
shelduck import ../../base/has_cmd.sh
shelduck import ./id.sh
shelduck import ./name.sh
shelduck import ../../result/set.sh

bobshell_user_home() {
	if ! bobshell_isset _bobshell_user_home; then
		if [ -n "${HOME:-}" ]; then
			_bobshell_user_home="$HOME"
		else
			# nss db
			bobshell_user_name
			if bobshell_result_check _bobshell_user_home && bobshell_has_cmd getent; then
				_bobshell_user_home=$(getent passwd "$_bobshell_user_home" 2>/dev/null)
				_bobshell_user_home=$(printf %s "$_bobshell_user_home" | cut -d: -f6)
			elif [ -r /etc/passwd ]; then # fallback to parsing /etc/passwd directly
				bobshell_user_id
				if bobshell_result_check _bobshell_user_home; then
					_bobshell_user_home=$(awk -F: -v uid="$_bobshell_user_home" '$3 == uid { print $6; exit }' /etc/passwd)
				fi
			else
				_bobshell_user_home=
			fi
		fi
	fi

	# return cached
	if [ -n "$_bobshell_user_home" ]; then
		bobshell_result_set_2 true "$_bobshell_user_home"
	else
		bobshell_result_set_1 false
	fi

}
