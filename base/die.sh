



bobshell_die() {
  # https://github.com/biox/pa/blob/main/pa
  printf '%s: %s\n' "${bobshell_app_name:-$(basename "$0")}" "${*:-error}" >&2
  exit 1
}
