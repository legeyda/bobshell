



shelduck import branch.sh
shelduck import ../result/check.sh
shelduck import ../assert.sh


test_no_repo() {
	# temp dir
	cd "$(mktemp -d)"

	bobshell_git_branch
	assert_error bobshell_result_check
}

test_1() {
	prepare_repo
	bobshell_git_branch
	assert_result_equals true main
}



prepare_repo() {
	# temp dir
	_prepare_repo=$(mktemp -d)
	cd "$_prepare_repo"
	unset _prepare_repo

	# init
	git init .
	git config user.name user
	git config user.email user@example.com

	# sample commits
	git checkout -B main
	printf %s hello > file.txt
	git add file.txt
	git commit --message=initial-commit

}
