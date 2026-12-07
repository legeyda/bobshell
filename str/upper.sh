

shelduck import ../result/set.sh
shelduck import ../result/append.sh
shelduck import ./ascii.sh



bobshell_str_upper() {
	if ! [ $# -eq 1 ]; then
		bobshell_result_set_2 false 'bobshell_str_upper: single argument expected'
		return
	fi

	if [ "${#1}" -gt 50 ]; then
		bobshell_str_upper_awk "$@"
		return
	fi

	bobshell_str_ascii "$1"
	if ! bobshell_result_check; then
		bobshell_str_upper_awk "$@"
		return
	fi

	bobshell_str_upper_sh "$@"
}

bobshell_str_upper_awk() {
	if bobshell_result_2=$(printf '%s\n' "$1" | awk '{ print toupper($0) }'); then
		bobshell_result_set_2 true "$bobshell_result_2"
	else
		bobshell_result_set_2 false 'error calling awk (see error above in stderr'
	fi
}

bobshell_str_upper_sh() {
	_bobshell_str_upper_sh__input=$1
	_bobshell_str_upper_sh__result=
	while [ -n "$_bobshell_str_upper_sh__input" ]; do
		_bobshell_str_upper_sh__byte=${_bobshell_str_upper_sh__input%"${_bobshell_str_upper_sh__input#?}"}
		case $_bobshell_str_upper_sh__byte in
			([a-z])
				case $_bobshell_str_upper_sh__byte in
					(a) _bobshell_str_upper_sh__byte=A ;;
					(b) _bobshell_str_upper_sh__byte=B ;;
					(c) _bobshell_str_upper_sh__byte=C ;;
					(d) _bobshell_str_upper_sh__byte=D ;;
					(e) _bobshell_str_upper_sh__byte=E ;;
					(f) _bobshell_str_upper_sh__byte=F ;;
					(g) _bobshell_str_upper_sh__byte=G ;;
					(h) _bobshell_str_upper_sh__byte=H ;;
					(i) _bobshell_str_upper_sh__byte=I ;;
					(j) _bobshell_str_upper_sh__byte=J ;;
					(k) _bobshell_str_upper_sh__byte=K ;;
					(l) _bobshell_str_upper_sh__byte=L ;;
					(m) _bobshell_str_upper_sh__byte=M ;;
					(n) _bobshell_str_upper_sh__byte=N ;;
					(o) _bobshell_str_upper_sh__byte=O ;;
					(p) _bobshell_str_upper_sh__byte=P ;;
					(q) _bobshell_str_upper_sh__byte=Q ;;
					(r) _bobshell_str_upper_sh__byte=R ;;
					(s) _bobshell_str_upper_sh__byte=S ;;
					(t) _bobshell_str_upper_sh__byte=T ;;
					(u) _bobshell_str_upper_sh__byte=U ;;
					(v) _bobshell_str_upper_sh__byte=V ;;
					(w) _bobshell_str_upper_sh__byte=W ;;
					(x) _bobshell_str_upper_sh__byte=X ;;
					(y) _bobshell_str_upper_sh__byte=Y ;;
					(z) _bobshell_str_upper_sh__byte=Z ;;
				esac
				;;
		esac
		_bobshell_str_upper_sh__result=$_bobshell_str_upper_sh__result$_bobshell_str_upper_sh__byte
		_bobshell_str_upper_sh__input=${_bobshell_str_upper_sh__input#?}
	done
	unset _bobshell_str_upper_sh__byte _bobshell_str_upper_sh__input
	bobshell_result_set_2 true "$_bobshell_str_upper_sh__result"
	unset _bobshell_str_upper_sh__result
}
