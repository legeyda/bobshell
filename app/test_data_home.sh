

shelduck import ../assert.sh
shelduck import ../result/assert.sh
shelduck import ./data_home.sh


test_1() {
	bobshell_app_data_home appname
	assert_result_equals true $HOME/.local/share/appname
}
