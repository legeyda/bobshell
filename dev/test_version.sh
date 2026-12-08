



shelduck import version.sh
shelduck import ../assert.sh



test_git_status_porcelain() {
	set -- git status --porcelain

	cd "$(mktemp -d)"
	assert_error "$@"
	assert_equals '' "$("$@" 2> /dev/null)"

	prepare_repo
	assert_equals '' "$("$@")"
	touch newfile
	assert_not_equals '' "$("$@")"
}



test_git_describe_exact_match() {
	set -- git describe --exact-match
	prepare_repo
	assert_error "$@"
	git tag leightweight
	assert_error "$@"
	git tag annotated --annotate --message tag-annotation
	assert_equals annotated $("$@")
}



test_git_describe_exact_match_tags() {
	set -- git describe --tags --exact-match

	prepare_repo
	assert_error "$@"
	git tag leightweight
	assert_equals leightweight "$("$@")"

	prepare_repo
	assert_error "$@"
	git tag annotated --annotate --message tag-annotation
	assert_equals annotated "$("$@")"
}



test_git_branch_show_current() {
	set -- git branch --show-current

	cd "$(mktemp -d)"
	assert_error "$@"

	prepare_repo
	assert_equals main "$("$@")"
}



test_dev_version() {
	cd "$(mktemp -d)"
	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check


	# snapshot without --allow-snapshot
	prepare_repo
	bobshell_dev_version
	assert_error bobshell_result_check


	# shapshot with --allow-snapshot
	bobshell_dev_version --allow-snapshot
	assert_result_equals true main-SNAPSHOT

	# local changes without --allow-dirty
	touch newfile
	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check # dirty repo without --allow-dirty

	# local changes with --allow-dirty
	bobshell_dev_version --allow-snapshot --allow-dirty
	assert_result_equals true main-SNAPSHOT+dirty.95f461ae

	# from release branch without --allow-snapshot
	git add .
	git commit --message=newfile
	git checkout -b release/XYZ
	bobshell_dev_version
	assert_error bobshell_result_check

	# from release branch with --allow-snapshot
	bobshell_dev_version --allow-snapshot
	assert_result_equals true XYZ-SNAPSHOT

	# release tag
	git tag vxyz
	bobshell_dev_version
	assert_result_equals true xyz

	# release tag with local changes without --allow-dirty
	touch onemorefile
	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check

	# ... and with --allow-dirty
	bobshell_dev_version --allow-dirty
	assert_result_equals true xyz+dirty.bfd02412

	# tag but not v*-tag
	git add .
	git commit --message=onemorefile
	git tag noversiontag
	bobshell_dev_version --allow-dirty
	assert_error bobshell_result_check


	#
	git tag vabc
	bobshell_dev_version
	assert_result_equals true abc

	#
	git tag vdef
	bobshell_dev_version
	assert_result_equals false 'duplicate tags'

	bobshell_dev_version --allow-snapshot
	assert_result_equals false 'duplicate tags'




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
