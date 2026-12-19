

shelduck import ../../assert.sh
shelduck import ../../result/assert.sh
shelduck import ./home.sh


test_1() {
	bobshell_user_home
	assert_result_equals true "$HOME"
}
