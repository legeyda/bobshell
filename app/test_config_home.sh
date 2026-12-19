

shelduck import ../assert.sh
shelduck import ../result/assert.sh
shelduck import ./config_home.sh


test_1() {
	bobshell_app_config_home appname
	assert_result_equals true $HOME/.config/appname
}
