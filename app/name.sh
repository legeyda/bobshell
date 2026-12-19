
shelduck import ./cache.sh
shelduck import ../result/check.sh

bobshell_app_name() {
	bobshell_app_name="$1"

	bobshell_app_cache "$bobshell_app_name"
	bobshell_result_check bobshell_app_cache || true
}
