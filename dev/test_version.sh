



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



test_no_repo() {

	#
	cd "$(mktemp -d)"
	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check


}

test_snapshot() {
	prepare_repo

	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-prerelease
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_result_equals true main-SNAPSHOT
}

test_dirty_snapshot() {
	prepare_repo

	touch newfile

	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check

	bobshell_dev_version --allow-prerelease
	assert_error bobshell_result_check

	bobshell_dev_version --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot --allow-prerelease
	assert_error bobshell_result_check

	bobshell_dev_version --allow-prerelease --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot --allow-dirty
	assert_result_equals true main-SNAPSHOT+dirty.95f461ae

}

test_prerelease() {
	prepare_repo
	git tag vxyz-rc

	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check

	bobshell_dev_version --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-prerelease
	assert_result_equals true xyz-rc
}

test_duplicate() {
	prepare_repo

	git tag v1
	bobshell_dev_version
	assert_result_equals true 1

	git tag noversiontag
	bobshell_dev_version
	assert_result_equals true 1

	git tag v2
	bobshell_dev_version
	assert_result_equals false 'duplicate tags'

	bobshell_dev_version --allow-prerelease
	assert_result_equals false 'duplicate tags'

	bobshell_dev_version --allow-snapshot
	assert_result_equals false 'duplicate tags'

}

test_prerelease() {
	prepare_repo
	git tag vxyz-rc

	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot
	assert_error bobshell_result_check

	bobshell_dev_version --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-snapshot --allow-dirty
	assert_error bobshell_result_check

	bobshell_dev_version --allow-prerelease
	assert_result_equals true xyz-rc
}

test_release() {
	prepare_repo

	git tag vxyz
	bobshell_dev_version
	assert_result_equals true xyz
}

test_dirty_release() {
	prepare_repo
	git tag vxyz

	touch newfile
	bobshell_dev_version
	assert_error bobshell_result_check

	bobshell_dev_version --allow-dirty
	assert_result_equals true xyz+dirty.95f461ae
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
