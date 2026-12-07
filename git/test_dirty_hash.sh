



shelduck import ./dirty_hash.sh
shelduck import ../assert.sh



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

test_dirty_hash() {
	prepare_repo

	bobshell_git_dirty_hash
	assert_result_equals true ''

	touch hi
	bobshell_git_dirty_hash
	assert_result_equals true 322443da
}
