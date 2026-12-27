
shelduck import ./clifford.sh
shelduck import ../assert.sh

shelduck transform replace clifford bobshell_clifford

create_parser() {
	clifford_param p param
	clifford_handler 'ppp=$1'

	clifford_flag f flag
	clifford_handler 'fff=true'

	clifford_param q qaram
	clifford_handler 'qqq=$1'

	clifford_flag g glag
	clifford_handler 'ggg=true'

	clifford_parser
	bobshell_result_assert parser
}

test_1() {
	create_parser

	unset ppp fff qqq ggg
	set -- --param=pval --flag -q qval -g
	eval "$parser"
	assert_equals pval "$ppp"
	assert_equals true "$fff"
	assert_equals qval "$qqq"
	assert_equals true "$ggg"
}

test_2() {
	create_parser
	# assertion_error
	unset ppp fff qqq ggg
	set -- --param=pval -gqqval
	eval "$parser"
	assert_equals pval "$ppp"
	assert_equals '' "${fff:-}"
	assert_equals qval "$qqq"
	assert_equals true "$ggg"

}

_test_3() {
	x=$(clifford -c 'param p param; handler '"'"'ppp=$1'"'")
	bobshell_die "DEBUG: $x"
}


func() {
	shelduck include --transform=bobshell_clifford - "$@" <<\EOF
	init
	handler unset xxx

	param x xandr
	var xxx

	flag hello
	var fff
EOF

	cat <<EOF
	init
	handler unset xxx

	param
EOF

}


test_4() {

	clifford_scope test_4
	clifford_param p param
	clifford_var pppv

	clifford_scope test_4
	clifford_parse -p hello


	assert_equals hello "$pppv"


}

test_5() {

	clifford_scope test_5
	clifford_flag f flag
		clifford_var f
	clifford_param p param
		clifford_var p


	unset f p
	clifford_parse
	assert_equals 0 "$_clifford__shift"
	assert_equals false "$f"
	assert_unset p

	unset f p
	assert_die clifford_parse -fp

	unset f p
	clifford_parse -fp=hello
	assert_equals 1 "$_clifford__shift"
	assert_equals true "$f"
	assert_equals hello "$p"

	unset f p
	clifford_parse -fphello
	assert_equals true "$f"
	assert_equals 1 "$_clifford__shift"
	assert_equals hello "$p"

	unset f p
	clifford_parse -fp hello
	assert_equals 2 "$_clifford__shift"
	assert_equals true "$f"
	assert_equals hello "$p"


}
