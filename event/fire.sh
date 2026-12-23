
shelduck import ../base.sh
shelduck import ../string.sh
shelduck import ./compile.sh
shelduck import ../misc/defun.sh

bobshell_event_fire() {
	if ! bobshell_command_available "$1"; then
		bobshell_event_compile bobshell_event_listener_"$1"
	fi

	_bobshell_event_fire="$1"
	shift
	set -- bobshell_event_listener_"$_bobshell_event_fire" "$@"
	unset _bobshell_event_fire

	"$@"
}
