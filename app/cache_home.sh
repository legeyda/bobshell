
shelduck import ../base/isset.sh
shelduck import ../str/upper.sh
shelduck import ../misc/user/id.sh
shelduck import ../misc/user/name.sh
shelduck import ../misc/user/home.sh


# fun: shelduck_init_cache appname [ APPVARNAME ]
bobshell_app_cache_home() {
	if [ $# -lt 2 ]; then
		bobshell_str_upper "$1"
		bobshell_result_assert
		set -- "$1" "$bobshell_result_2"
	fi

	for bobshell_result_2 in CACHE_HOME CACHE_DIR CACHE; do
		bobshell_var_get "$2"_$bobshell_result_2
		if bobshell_result_check && [ -n "$bobshell_result_2" ]; then
			return
		fi
	done

	bobshell_var_get "$2"_HOME
	if bobshell_result_check && [ -n "$bobshell_result_2" ]; then
		bobshell_result_2="$bobshell_result_2/cache"
		return
	fi

	if [ -n "${CACHE_DIRECTORY:-}" ]; then
		bobshell_result_set_2 true "${CACHE_DIRECTORY%%:*}"
		if [ -n "$bobshell_result_2" ]; then
			return
		fi
	fi

	# value from xdg
	bobshell_var_get XDG_CACHE_HOME
	if bobshell_result_check; then
		bobshell_result_2="$bobshell_result_2/$1"
		return
	fi

	bobshell_user_home
	if bobshell_result_check; then
		bobshell_result_2="$bobshell_result_2"/.cache/"$1"
		return
	fi


	for bobshell_result_2 in /var/opt/"$1"/cache /var/cache/"$1"; do
		if [ -d "$bobshell_result_2" ] && [ -w "$bobshell_result_2" ]; then
			bobshell_result_set_2 true "$bobshell_result_2"
			return
		fi
	done

	bobshell_user_id
	bobshell_result_assert _bobshell_app_cache_home__uid
	_bobshell_app_cache_home="${TMPDIR:-/tmp}/$1-cache-$_bobshell_app_cache_home__uid"
	if [ -e "$_bobshell_app_cache_home" ]; then
		if [ -d "$_bobshell_app_cache_home" ] && [ -O "$_bobshell_app_cache_home" ]; then
			unset _bobshell_app_cache_home
		else
			bobshell_result_set_2 true "$_bobshell_app_cache_home"
			unset _bobshell_app_cache_home _bobshell_app_cache_home__uid
			return
		fi
	else
		mkdir -p "$_bobshell_app_cache_home"
		chmod 700 "$_bobshell_app_cache_home"
		chown "$_bobshell_app_cache_home__uid" "$_bobshell_app_cache_home"
		bobshell_result_set_2 true "$_bobshell_app_cache_home"
		unset _bobshell_app_cache_home__uid
		return
	fi


	bobshell_result_set_1 false
}
