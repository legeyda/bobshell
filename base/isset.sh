# use isset OPTVARNAME
bobshell_isset() {
	eval "test \"\${$1+defined}\" = defined"
}
