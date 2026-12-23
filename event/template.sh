

shelduck import ../base.sh


bobshell_event_template() {
	if bobshell_isset_2 "$@"; then
		if bobshell_isset bobshell_event_listener_"${1}_template"; then
			_bobshell_event_template=$(bobshell_getvar bobshell_event_listener_"${1}_template")
			if [ "$_bobshell_event_template" == "$2" ]; then
				unset _bobshell_event_template
				return
			fi
			unset _bobshell_event_template
		fi
		bobshell_putvar bobshell_event_listener_"${1}_template" "$2"
	else
		if bobshell_isset bobshell_event_listener_"${1}_template"; then
			unset bobshell_event_listener_"${1}_template"
		else
			return
		fi
	fi
	unset -f bobshell_event_listener_"$1"
}
