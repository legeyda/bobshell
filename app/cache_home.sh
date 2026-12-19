
shelduck import ../base/isset.sh
shelduck import ../str/upper.sh
shelduck import ../misc/user/id.sh
shelduck import ../misc/user/name.sh


# fun: shelduck_init_cache appname [ APPVARNAME ]
bobshell_app_cache_home() {
	if [ $# -lt 2 ]; then
		bobshell_str_upper "$1"
		bobshell_result_assert
		set -- "$1" "$bobshell_result_2"
	fi

	while true; do
		bobshell_var_get "$2"_CACHE_HOME
		if bobshell_result_check _bobshell_app_cache_home; then
			break
		fi

		bobshell_var_get "$2"_CACHE_DIR
		if bobshell_result_check _bobshell_app_cache_home; then
			break
		fi

		bobshell_var_get "$2"_CACHE
		if bobshell_result_check _bobshell_app_cache_home; then
			break
		fi

		bobshell_var_get "$2"_HOME
		if bobshell_result_check _bobshell_app_cache_home; then
			_bobshell_app_cache_home="$_bobshell_app_cache_home/cache"
			break
		fi

		# value from systemd
		bobshell_var_get CACHE_DIRECTORY
		if bobshell_result_check _bobshell_app_cache_home; then
			_bobshell_app_cache_home="${_bobshell_app_cache_home%%:*}"
			break
		fi

		# value from xdg
		bobshell_var_get XDG_CACHE_HOME
		if bobshell_result_check _bobshell_app_cache_home; then
			_bobshell_app_cache_home="$_bobshell_app_cache_home/$1"
			break
		fi

		# value from HOME
		bobshell_var_get HOME
		if bobshell_result_check _bobshell_app_cache_home && [ -d "$_bobshell_app_cache_home" ]; then
			_bobshell_app_cache_home="$_bobshell_app_cache_home/.cache/$1"
			break
		fi

		_bobshell_app_cache_home=/var/opt/"$1"/cache
		if [ -d "$_bobshell_app_cache_home" ] && [ -w "$_bobshell_app_cache_home" ]; then
			break
		fi
		unset _bobshell_app_cache_home

		_bobshell_app_cache_home=/var/cache/"$1"
		if [ -d "$_bobshell_app_cache_home" ] && [ -w "$_bobshell_app_cache_home" ]; then
			break
		fi
		unset _bobshell_app_cache_home


		bobshell_user_name
		if bobshell_result_check; then
			_bobshell_app_cache_home="$bobshell_result_2"-
		else
			_bobshell_app_cache_home=
		fi
		bobshell_user_id
		bobshell_result_assert
		_bobshell_app_cache_home="${TMPDIR:-/tmp}/${_bobshell_app_cache_home}$1-cache-$bobshell_result_2"
		if [ -e "$_bobshell_app_cache_home" ]; then
			if [ -d "$_bobshell_app_cache_home" ] && [ -O "$_bobshell_app_cache_home" ]; then
				unset _bobshell_app_cache_home
			else
				break
			fi
		else
			bobshell_user_id
			if bobshell_result_check _bobshell_app_cache_home__uid; then
				mkdir -p "$_bobshell_app_cache_home"
				chmod 700 "$_bobshell_app_cache_home"
				chown "$_bobshell_app_cache_home__uid" "$_bobshell_app_cache_home"
				unset _bobshell_app_cache_home__uid
				break
			fi
		fi

		bobshell_result_set_1 false
		return
	done

	bobshell_result_set_2 true "$_bobshell_app_cache_home"
	unset _bobshell_app_cache_home
}
