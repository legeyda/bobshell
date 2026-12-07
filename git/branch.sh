
shelduck import ../result/set.sh

bobshell_git_branch() {
	if [ $# -gt 0 ]; then
		bobshell_die 'bobshell_dev_branch: arguments not supported'
	fi
	if _bobshell_dev_branch=$(git branch --show-current 2>&1); then
		bobshell_result_set_2 true "$_bobshell_dev_branch"
		unset _bobshell_dev_branch
	else
		bobshell_result_set_2 false "bobshell_dev_branch: call git failed (not a git repo? no branch?): $_bobshell_dev_branch"
	fi
	unset _bobshell_dev_branch
}
