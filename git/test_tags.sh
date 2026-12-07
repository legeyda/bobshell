



shelduck import ./tags.sh
shelduck import ../result/check.sh
shelduck import ../assert.sh



test_not_a_git_repo() {
	cd "$(mktemp -d)"
	bobshell_git_tags
	assert_error bobshell_result_check
}


test_1() {
	prepare_repo
	bobshell_git_tags
	assert_result_equals true

	git tag t2
	bobshell_git_tags
	assert_result_equals true t2

	git tag t1
	bobshell_git_tags
	assert_result_equals true t1 t2

	git tag t3
	bobshell_git_tags
	assert_result_equals true t1 t2 t3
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
