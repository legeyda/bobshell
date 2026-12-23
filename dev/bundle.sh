
shelduck transform replace ▬ bobshell_dev_bundle


# fun: ▬ heads/main tags/v0.1.0
▬() {
	_▬__cwd=$(pwd)

	#
	▬_cli "$@"
	shift "$_bobshell_clifford__shift"


	if [ -z "$_▬_cli__urls" ]; then
		bobshell_result_set false 'at least one url expected'
		return
	fi

	#
	if [ $# -eq 0 ]; then
		_▬__root=.
	elif [ $# -eq 1 ]; then
		_▬__root="$1"
	elif [ $# -gt 1 ]; then
		bobshell_result_set false 'one or zero arguments expected'
		return
	fi

	#
	eval 'set -- "$@" $_▬_cli__urls'

	#
	_▬__buffer=
	▬_printf '
bobshell_event_listen shelduck_fetch_event '"'"'%s_shelduck_fetch_event_listener "$@"'"'"'

%s_shelduck_fetch_event_listener() {
	case "$1" in' "$▬_cli__name" "$▬_cli__name"
	while [ $# -gt 0 ]; do
		▬_printf '
		(%s/*)
			set -- "${1#%s/}" ;;' "$1" "$1"
		shift
	done
	▬_printf '
		(*)
			bobshell_result_set false
			return ;;
	esac
'


	▬_dir /
	unset _▬__root _▬__cwd

	▬_printf %s '
}'

	bobshell_result_set true "$_▬__buffer"
}

▬_cli() {
	shelduck include --transform=bobshell_clifford - "$@" <<\EOF
init
handler _▬_cli__urls=
handler _▬_cli__ignores=

param n name
var ▬_cli__name

param u url
handler '▬_cli_url "$@"'

param i ignore
handler '▬_cli_ignores "$@"'

EOF
}

▬_cli_url() {
	bobshell_str_rstrip "$1" /
	bobshell_str_quote "$bobshell_result_1"
	_▬_cli__urls="$_▬_cli__urls $bobshell_result_1"
}

▬_cli_ignores() {
	bobshell_str_rstrip "$1" /
	bobshell_str_quote "$bobshell_result_1"
	_▬_cli__ignores="$_▬_cli__ignores $bobshell_result_1"
}

# fun: ▬
▬_dir() {
	_▬_dir="${1:-/}"
	if ! bobshell_ends_with "$_▬_dir" /; then
		_▬_dir="$_▬_dir/"
	fi

	# list files
	cd "$_▬__root$_▬_dir"
	set -- *
	cd "$_▬__cwd"

	#
	if [ $# -eq 1 ] && ! [ -e "$_▬__root$_▬_dir$1" ]; then
		return
	fi



	for _▬_dir__item; do
		shift

		eval 'bobshell_str_match "$_▬_dir__item" '"$_▬_cli__ignores"
		if bobshell_result_check; then
			continue
		fi
		eval 'bobshell_str_match "$_▬_dir$_▬_dir__item" '"$_▬_cli__ignores"
		if bobshell_result_check; then
			continue
		fi



		if [ -f "$_▬__root$_▬_dir$_▬_dir__item" ]; then
			:
		elif [ -d "$_▬__root$_▬_dir$_▬_dir__item" ]; then
			:
		else
			continue
		fi
		set -- "$@" "$_▬_dir__item"
	done
	unset _▬_dir__item

	if [ $# -eq 0 ]; then
		unset _▬_dir
		return
	fi


	▬_printf %s '
	case "$1" in'

	for _▬_dir__item; do
		if ! [ -e "$_▬__root$_▬_dir$_▬_dir__item" ]; then
			continue
		fi
		if [ -f "$_▬__root$_▬_dir$_▬_dir__item" ]; then
			bobshell_resource_copy_file_to_var "$_▬__root$_▬_dir$_▬_dir__item" _▬_dir__content
			▬_printf '
		('"'"'%s'"'"')
			bobshell_result_set true '"''"'
			bobshell_result_2=$(cat<<\EOF_bobshell_shelduck_fetch_event_listener_fefdfaef_3a7a_4369_bb51_bacc44b33ee3
%s
EOF''_bobshell_shelduck_fetch_event_listener_fefdfaef_3a7a_4369_bb51_bacc44b33ee3
)
			bobshell_event_stop
			return' "$_▬_dir__item" "$_▬_dir__content"
			unset _▬_dir__content


		elif [ -d "$_▬__root$_▬_dir$_▬_dir__item" ]; then
			▬_printf '
			('"'"'%s/'"'"'*)
				set -- "${1#%s/}" "$@"
' "$_▬_dir__item" "$_▬_dir__item"
			set -- "$_▬_dir"
			▬_dir "$_▬_dir/$_▬_dir__item"
			_▬_dir="$1"
			▬_printf %s '
				shift
'


		else
			bobshell_die unknown file type "$_▬_dir/$_▬_dir__item"
		fi

		▬_printf %s '
				;;
'

	done
	unset _▬_dir__item

	▬_printf %s '
	esac'
}


▬_printf() {
	_▬_printf=$(printf "$@"; printf z)
	_▬_printf=${_▬_printf%z}
	_▬__buffer="$_▬__buffer$_▬_printf"
	unset _▬_printf
}
