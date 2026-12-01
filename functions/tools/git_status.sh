#!/usr/bin/env bash

# @describe Display working-tree file statuses from `HEAD`.
# @option --path Optional path to narrow the working tree
# @option --chdir Optional directory to run from
# Underlying command: `git -C status -s`
# @env LLM_OUTPUT=/dev/stdout The output path

git_status() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if [ -n "${argc_path}" ]; then
		status="$(git "${chdir_opt[@]}" status -s -- "${argc_path}" 2>/dev/null)"
	else
		status="$(git "${chdir_opt[@]}" status -s 2>/dev/null)"
	fi

	if [ -n "${status}" ]; then
		printf "**Git status:**\n%s\n" "${status}" >> "${LLM_OUTPUT}"
	else
		printf "**Git status empty.**\n" >> "${LLM_OUTPUT}"
	fi
}

main() {
	git_status "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
