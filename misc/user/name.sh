shelduck import ../../result/set.sh



bobshell_user_name() {
	if bobshell_result_2=$(id -un 2>/dev/null); then
		bobshell_result_set_2 true "$bobshell_result_2"
	elif bobshell_result_2=$(whoami 2>/dev/null); then
		bobshell_result_set_2 true "$bobshell_result_2"
	else
		bobshell_result_set_1 false
	fi
}
