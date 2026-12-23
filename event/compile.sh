
shelduck import ../base.sh
shelduck import ../string.sh
shelduck import ../misc/defun.sh

bobshell_event_compile() {
	_bobshell_event_compile__name="$1"
	shift
	_bobshell_event_compile__code=$(bobshell_getvar bobshell_event_listener_"$_bobshell_event_compile__name" '')
	if bobshell_isset bobshell_event_listener_"${_bobshell_event_compile__name}_template"; then
		_bobshell_event_compile__template=$(bobshell_getvar bobshell_event_listener_"${_bobshell_event_compile__name}_template")
		_bobshell_event_compile__code=$(bobshell_replace "$_bobshell_event_compile__template" '{}' "$_bobshell_event_compile__code")
		unset _bobshell_event_compile__template
	fi

	bobshell_defun bobshell_event_listener_"$_bobshell_event_compile__name" '
unset _bobshell_event_stop_flag

bobshell_event_listener_'"$_bobshell_event_compile__name"'_wrap "$@"

unset _bobshell_event_stop_flag
'

	bobshell_defun bobshell_event_listener_"$_bobshell_event_compile__name"_wrap "${_bobshell_event_compile__code:-true}"

	unset _bobshell_event_compile__name _bobshell_event_compile__code
}
