
shelduck import ./cache_home.sh
shelduck import ./config_home.sh
shelduck import ./data_home.sh

shelduck import ../result/check.sh

bobshell_app_name() {
	bobshell_app_name="$1"

	bobshell_app_cache_home "$bobshell_app_name"
	bobshell_result_check bobshell_app_cache_home || true

	bobshell_app_config_home "$bobshell_app_name"
	bobshell_result_check bobshell_app_config_home || true

	bobshell_app_data_home "$bobshell_app_name"
	bobshell_result_check bobshell_app_data_home || true


}
