


shelduck import ../base.sh
shelduck import ../misc/log.sh
shelduck import ../result/assert.sh
shelduck import ../misc/subcommand.sh

shelduck transform replace clf bobshell_clifford

# fun: shcli FUNC [ -c COMMAND | -s | FILE ]
shcli() {
	_shcli__wrap="$1"
	shift
	_shcli__input=file
	while [ "$#" -gt 0 ]; do
		case "$1" in
			(--)
				shift
				break ;;
			(-c)
				_shcli__input=command
				shift
				;;
			(-s)
				_shcli__input=stdin
				shift
				;;
			(*)
				break ;;
		esac
	done

	case "$_shcli__input" in
		(stdin)
			_shcli__input="$(cat)"
			;;
		(command)
			_shcli__input="$1"
			shift
			;;
		(file)
			_shcli__input="$(cat "$1")"
			shift
			;;
	esac
	set -- "$_shcli__wrap" "$_shcli__input" "$@"
	unset _shcli__wrap _shcli__input

 	"$@"


}

clf() (
	shcli clf_compile
	_clf__input=file
	while [ "$#" -gt 0 ]; do
		case "$1" in
			(--)
				shift
				break ;;
			(-c)
				_clf__input=command
				shift
				;;
			(-s)
				_clf__input=stdin
				shift
				;;
			(*)
				break ;;
		esac
	done

	case "$_clf__input" in
		(stdin)
			_clf__input="$(cat)"
			;;
		(command)
			_clf__input="$1"
			shift
			;;
		(file)
			_clf__input="$(cat "$1")"
			shift
			;;
	esac
	set -- "$_clf__input"
	unset _clf__input

	clf_compile "$@"
	bobshell_result_assert -- clifford: compilation failed
	printf %s "$bobshell_result_2"
)





clf_compile() {
	clf_state_clear
	for _clf_compile__item in init \
			param flag handler \
			var var_default_value var_default_unset var_flag_value; do
		eval "$_clf_compile__item"'() {
		clf_'"$_clf_compile__item"' "$@"
}'
	done
	unset _clf_compile__item
	eval "$*" > /dev/null
	clf_parser
}



# fun: clf_scope SCOPENAME
clf_scope() {
	if bobshell_isset _clf__scope; then
		if [ "$_clf__scope" = "$1" ]; then
			bobshell_log_trace "clf_scope: equal scopes $1, do nothing"
			return
		fi
		clf_state_copy _clf_ "$_clf__scope"
	fi
	_clf__scope="$1"
	clf_state_copy "$1" _clf_
}



clf_state_copy() {
	eval '
'"$2"'_script_init="${'"$1"'_script_init:-}"
'"$2"'_script_parse_1="${'"$1"'_script_parse_1:-}"
'"$2"'_script_parse_2="${'"$1"'_script_parse_2:-}"'
}



clf_state_clear() {
	unset _clf__script_init _clf__script_parse_1 _clf__script_parse_2
}

################# DSL ##################

clf_init() {
	clf_block_end
	clf_block_start init
}



clf_param() {
	if ! [ $# -ge 1 ]; then
		bobshell_die 'clf_param: at least one param option expected'
	fi
	clf_block_end
	clf_block_start param
	_clf__param_names="$*"
	# _clf__var_default_unset=true
}



clf_flag() {
	if ! [ $# -ge 1 ]; then
		bobshell_die 'clf_flag: at least one flag option expected'
	fi
	clf_block_end
	clf_block_start flag
	_clf__flag_names="$*"
	# _clf__var_default_unset=false
	# _clf__default_value=false
}



clf_var() {
	_clf__var="$1"
}



clf_var_default_unset() {
	_clf__var_default_unset=true
}



clf_var_flag_value() {
	_clf__var_flag_value=true
}



clf_var_default_value() {
	_clf__var_default_value="$1"
}



# var --default-unset _xyz_var_name
clf_handler() {
	if ! [ $# -ge 1 ]; then
		bobshell_die 'clf_handler: handler cannot be empty'
	fi
	_clf__handler="${_clf__handler:-}${_clf__handler:+
}$*"
}











########################








clf_block_start() {
	_clf__block="$1"
}



clf_block_end() {
	if [ -z "${_clf__block:-}" ]; then
		return
	fi



	case "${_clf__block:-}" in
		(init|param|flag|clean)
			clf_block_"$_clf__block"_end "$@"
			;;
		(*)
			clf_error 'assertion failed: unexpected block type: '"$_clf__block"
			;;
	esac

	unset _clf__block _clf__param_names _clf__flag_names _clf__handler
	unset _clf__var _clf__var_default_unset _clf__var_flag_value _clf__var_default_value
}

# compiler
#
#
# var
clf_block_param_end() {
	if bobshell_isset _clf__var; then
		if   bobshell_isset _clf__var_default_unset; then
			clf_script_init unset "$_clf__var"
		elif bobshell_isset _clf__var_default_value; then
			bobshell_str_quote "$_clf__var_default_value"
			clf_script_init "$_clf__var"="$bobshell_result_1"
		else
			clf_script_init unset "$_clf__var"
		fi
		clf_handler "$_clf__var"'="$1"'
	fi


	: "${_clf__script_parse_1:=}"
	: "${_clf__script_parse_2:=}"


	local name
	local list1=
	local list2=
	for name in $_clf__param_names; do
		case "$name" in
			(?)
				list1="$list1${list1:+|}"'-'"$name"
				list2="$list2${list2:+|}"'-'"$name"'=*'
				_clf__script_parse_2="$_clf__script_parse_2"'

						('"$name"'=*)
							set -- "${_clf_param__stack#?=}" "$@"
							# handler start
							'"$_clf__handler"'
							# handler end
							shift
							break
							;;

						('"$name"')
							if [ $# -lt 1 ]; then
								clf_error "'"$name"': argument expected"
								return
							fi
							# handler start
							'"$_clf__handler"'
							# handler end
							shift
							_clf__shift=$(( _clf__shift + 1 ))
							break
							;;


						('"$name"'*)
							set -- "${_clf_param__stack#?}" "$@"
							# handler start
							'"$_clf__handler"'
							# handler end
							shift
							break
							;;

'
				;;

			(*)
				list1="$list1${list1:+|}"'--'"$name"
				list2="$list2${list2:+|}"'--'"$name"'=*'
				;;
		esac
	done

	_clf__script_parse_1="$_clf__script_parse_1"'
			('"$list1"')
				if [ $# -lt 2 ]; then
					clf_error "$1: argument expected"
					return
				fi
				shift
				# handler start
				'"$_clf__handler"'
				# handler end
				shift
				_clf__shift=$(( _clf__shift + 2)) # todo
				;;

			('"$list2"')
				set -- "${1#*=}" "$@"
				# handler start
				'"$_clf__handler"'
				# handler end
				shift 2
				_clf__shift=$(( _clf__shift + 1 ))
				;;
'


}




clf_block_flag_end() {
	if bobshell_isset _clf__var; then
		if   bobshell_isset _clf__var_default_unset; then
			clf_script_init unset "$_clf__var"
		elif bobshell_isset _clf__var_default_value; then
			bobshell_str_quote "$_clf__var_default_value"
			clf_script_init "$_clf__var"="$bobshell_result_1"
		else
			clf_script_init "$_clf__var"'=false'
		fi

		if bobshell_isset _clf__var_flag_value; then
			bobshell_str_quote "$_clf__var_flag_value"
			clf_handler "$_clf__var"'="$bobshell_result_1"'
		else
			clf_handler "$_clf__var"'=true'
		fi
	fi


	: "${_clf__script_parse_1:=}"
	: "${_clf__script_parse_2:=}"

	local name
	local list=
	for name in $_clf__flag_names; do
		case "$name" in
			(?)
				list="$list${list:+|}"'-'"$name"
				_clf__script_parse_2="$_clf__script_parse_2"'
						('"$name"'*)
							# handler start
							'"$_clf__handler"'
							# handler end
							;;
'
				;;
			(*)
				list="$list${list:+|}"'--'"$name"
				;;
		esac
	done

	_clf__script_parse_1="$_clf__script_parse_1"'
			('"$list"')
				shift
				# handler start
				'"$_clf__handler"'
				# handler end
				_clf__shift=$(( _clf__shift + 1 )) # todo
				;;
'
}



clf_block_init_end() {
	if [ -z "${_clf__handler:-}" ]; then
		return
	fi
	clf_script_init "$_clf__handler"
}

clf_script_init() {
	_clf__script_init="${_clf__script_init:-}${_clf__script_init:+
}$*"
}



clf_parse() {
	clf_parser
	bobshell_result_assert
	eval "$bobshell_result_2"
}



clf_parser() {
	clf_block_end
	bobshell_result_set true '

	# before handler start
	'"${_clf__script_init:-}"'
	# before handler end

	_clf__shift=0
	while [ $# -gt 0 ]; do
		case "$1" in

			(--)
				shift
				_clf__shift=$(( _clf__shift + 1 ))
				break
				;;

'"$_clf__script_parse_1"'

			(--*)
				clf_error "unkown long option: $1"
				exit 1
				;;

			(-?*)
				_clf_param__stack="${1#?}"
				shift
				_clf__shift=$(( _clf__shift + 1 ))
				while [ -n "$_clf_param__stack" ]; do
					case "$_clf_param__stack" in
'"$_clf__script_parse_2"'

						(*)
							clf_error "unexpected option \"${_clf_param__stack%${_clf_param__stack#?}}\" in combined arg \"$1\""
							;;
					esac
					_clf_param__stack="${_clf_param__stack#?}"
				done
				unset _clf_param__stack
				;;

			*)
				break
		esac
	done
'



}



clf_error() {
	bobshell_die "$@"
}
