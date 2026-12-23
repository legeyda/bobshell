
shelduck import ../base.sh

bobshell_event_get() {

	_bobshell_event_get="$1"
	shift
	set -- bobshell_event_listener_"$_bobshell_event_get" "$@"
	unset _bobshell_event_get

	bobshell_getvar "$@"
}
