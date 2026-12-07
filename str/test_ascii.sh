
shelduck import ../assert.sh
shelduck import ./ascii.sh



test_1() {
	bobshell_str_ascii 123
	assert_result_equals true
}

test_2() {
	bobshell_str_ascii ABC
	assert_result_equals true
}

test_3() {
	bobshell_str_ascii 'hello hello hello'
	assert_result_equals true
}

test_4() {
	bobshell_str_ascii 'привет'
	assert_result_equals false
}
