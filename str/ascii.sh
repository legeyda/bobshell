
shelduck import ../base.sh
shelduck import ../result/set.sh


bobshell_str_ascii() {
	if [ "${LC_ALL:-}" = C ]; then
		bobshell_str_do_ascii "$@"
	elif bobshell_isset LC_ALL; then
		_bobshell_str_ascii__old=$LC_ALL
		LC_ALL=C
		bobshell_str_do_ascii "$@"
		LC_ALL="$_bobshell_str_ascii__old"
		unset _bobshell_str_ascii__old
	else
		LC_ALL=C
		bobshell_str_do_ascii "$@"
		unset LC_ALL
	fi
}

bobshell_str_do_ascii() {
	case $1 in
		*[![:print:][:cntrl:]]*) bobshell_result_set_1 false ;;
		*) bobshell_result_set_1 true ;;
	esac
}
