#!/usr/bin/env bash

# @describe Show Git commit information.
# @option --id Optional commit id
# @option --chdir Optional directory to run from
# Underlying command: `git -C show`
# @env LLM_OUTPUT=/dev/stdout The output path

git_show() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if [ -n "${argc_id}" ]; then
		show="$(git "${chdir_opt[@]}" show "${argc_id}" 2>/dev/null)"
	else
		show="$(git "${chdir_opt[@]}" show 2>/dev/null)"
	fi

	if [ -n "${show}" ]; then
		printf "**Git show:**\n%s\n" "${show}" >> "${LLM_OUTPUT}"
	else
		printf "**Git show empty.**\n" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	git_show "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
