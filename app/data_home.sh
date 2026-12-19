
shelduck import ../str/upper.sh
shelduck import ../var/get.sh
shelduck import ../result/set.sh
shelduck import ../result/assert.sh
shelduck import ../misc/user/home.sh

bobshell_app_data_home() {
	if [ $# -lt 2 ]; then
		bobshell_str_upper "$1"
		bobshell_result_assert
		set -- "$1" "$bobshell_result_2"
	fi

	#
	for bobshell_result_2 in DATA_HOME DATA_DIR DATA; do
		bobshell_var_get "$2"_$bobshell_result_2
		if bobshell_result_check && [ -n "$bobshell_result_2" ]; then
			return
		fi
	done

	bobshell_var_get "$2"_HOME
	if bobshell_result_check && [ -n "$bobshell_result_2" ]; then
		bobshell_result_set_2 true "$bobshell_result_2"/data
		return
	fi


	if [ -n "${DATA_DIRECTORY:-}" ]; then
		bobshell_result_set_2 true "${DATA_DIRECTORY%%:*}"
		if [ -n "$bobshell_result_2" ]; then
			return
		fi
	fi

	if [ -n "${XDG_DATA_HOME:-}" ]; then
		bobshell_result_set_2 true "$XDG_DATA_HOME/$1"
		return
	fi

	bobshell_user_home
	if bobshell_result_check; then
		bobshell_result_2="$bobshell_result_2"/.local/share/"$1"
		return
	fi

	for bobshell_result_2 in /opt/"$1"/data /var/lib/"$1" /usr/local/share/"$1" /usr/share/"$1"; do
		if [ -d "$bobshell_result_2" ] && [ -w "$bobshell_result_2" ]; then
			bobshell_result_set_2 true "$bobshell_result_2"
			return
		fi
	done

	bobshell_result_set_1 false
}
