

shelduck import ../assert.sh
shelduck import ../result/assert.sh
shelduck import ./cache_home.sh


test_1() {
	bobshell_app_cache_home appname
	assert_result_equals true $HOME/.cache/appname
}
