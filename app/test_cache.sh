

shelduck import ../assert.sh
shelduck import ../result/assert.sh
shelduck import ./cache.sh


test_1() {
	bobshell_app_cache appname
	assert_result_equals true $HOME/.cache/appname
}
