


shelduck import ../misc/log.sh
shelduck import ../event/listen.sh



bobshell_signal_init() {
	_bobshell_signal_list=
shelduck include --transform=script - "$@" <<\INCLUDE_EOF

# fun: bobshell_signal_def SYMBOLIC_NAME_UPPER SYMBOLIC_NAME_LOWER INTEGER_CODE DEFAULT_ACTION [ DESCRIPTION ]
bobshell_signal_def() {
	cat <<CAT_EOF
_bobshell_signal_list="\${_bobshell_signal_list:-} $1"


bobshell_signal_default_$2() {
	bobshell_signal_action_$4 $1 ${3:-0}
}

bobshell_signal_trap_$2() {
	bobshell_signal_default_$2 "\$@"
}

trap 'bobshell_signal_trap_$2 $1 ${3:-}' $1

CAT_EOF
}

bobshell_signal_def ABRT   abrt    6 dump   # Process abort signal
bobshell_signal_def ALRM   alrm   14 term   # Alarm clock
bobshell_signal_def BUS    bus    '' dump   # Access to an undefined portion of a memory object
bobshell_signal_def CHLD   chld   '' ignore # Child process terminated, stopped, or continued
bobshell_signal_def CONT   cont   '' cont   # Continue executing, if stopped
bobshell_signal_def FPE    fpe     8 dump   # Erroneous arithmetic operation
bobshell_signal_def HUP    hup     1 term   # Hangup
bobshell_signal_def ILL    ill     4 dump   # Illegal instruction
bobshell_signal_def INT    int     2 term   # Terminal interrupt signal
bobshell_signal_def KILL   kill    9 term   # Kill (cannot be caught or ignored)
bobshell_signal_def PIPE   pipe   13 term   # Write on a pipe with no one to read it
bobshell_signal_def QUIT   quit    3 dump   # Terminal quit signal
bobshell_signal_def SEGV   segv   11 dump   # Invalid memory reference
bobshell_signal_def STOP   stop   '' stop   # Stop executing (cannot be caught or ignored)
bobshell_signal_def SYS    sys    '' dump   # Bad system call
bobshell_signal_def TERM   term   15 term   # Termination signal
bobshell_signal_def TRAP   trap    5 dump   # Trace/breakpoint trap
bobshell_signal_def TSTP   tstp   '' stop   # Terminal stop signal
bobshell_signal_def TTIN   ttin   '' stop   # Background process attempting read
bobshell_signal_def TTOU   ttou   '' stop   # Background process attempting write
bobshell_signal_def USR1   usr1   '' term   # User-defined signal 1
bobshell_signal_def USR2   usr2   '' term   # User-defined signal 2
bobshell_signal_def URG    urg    '' ignore # Out-of-band data is available at a socket
bobshell_signal_def VTALRM vtalrm '' term   # Virtual timer expired
bobshell_signal_def XCPU   xcpu   '' dump   # CPU time limit exceeded
bobshell_signal_def XFSZ   xfsz   '' dump   # File size limit exceeded
bobshell_signal_def WINCH  winch  '' ignore # Terminal window size changed

INCLUDE_EOF

}











# bobshell_signal_trap_*
# 	bobshell_signal_default_trap_*
# 		bobshell_signal_action_*
# 	bobshell_signal_custom_trap_*
# 		bobshell_signal_*_event


bobshell_signal_exit() {
	local code="${1:-0}"
	trap - EXIT
	if [ 0 = "$code" ]; then
		bobshell_event_fire bobshell_signal_success_exit_event
	else
		bobshell_event_fire bobshell_signal_error_exit_event
	fi
	bobshell_event_fire bobshell_signal_exit_event
	exit "$1"
}

bobshell_signal_exit_trap() {
	true
}

# bobshell_signal_action_dump  SYMBOLIC_NAME INTEGER_CODE
bobshell_signal_action_dump() {
	bobshell_signal_log coredump "$@"
	# trap 'bobshell_signal_exit '"$(( 128 + "${2:-0}" ))" QUIT
	trap - QUIT
	kill -s QUIT "$$"
	# useless to restore original trap since process is killed immediately
}

bobshell_signal_action_term() {
	bobshell_signal_log term "$@"
	bobshell_signal_exit
}

bobshell_signal_action_ignore() {
	bobshell_signal_log ignore "$@"
}

bobshell_signal_action_stop() {
	bobshell_signal_log stop "$@"
	kill -s STOP "$$"
}

bobshell_signal_action_cont() {
	bobshell_signal_log continue "$@"
	# already continued
}



bobshell_signal_log() {
	bobshell_log_debug bobshell_signal_log: signal "$2" "#${3:--}" "(default action $1)"
}

# bobshell_signal_listen SIGNAL [eval] code ...
bobshell_signal_listen() {
	local upper_name=$(bobshell_lower_case "$1")
	if bobshell_contains "$_bobshell_signal_list" " $upper_name "; then
		bobshell_die "wrong signal: $1, should be one of: $_bobshell_signal_list"
	fi
	local lower_name=$(bobshell_lower_case "$1")
	shift


	if [ eval = "$1" ]; then
		shift
	else
		bobshell_str_quote "$@"
		set -- "$bobshell_result_1"
	fi
	bobshell_event_listen  bobshell_signal_"${lower_name}"_event "$*"
	bobshell_event_compile bobshell_signal_"${lower_name}"_event


	eval 'bobshell_signal_trap_'"$lower_name"'() {
	bobshell_event_fire bobshell_signal_'"${lower_name}"'_event "$@"
}'


}


bobshell_signal_init
