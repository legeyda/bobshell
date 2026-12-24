shelduck import ../assert.sh
shelduck import ../event/listen.sh
shelduck import ./signal.sh



test_signal() {
	bobshell_event_listen bobshell_signal_success_exit 'touch ./target/bobshell_signal_success_exit.txt'
	bobshell_event_listen bobshell_signal_exit         'touch ./target/bobshell_signal_exit.txt'
	false
}
