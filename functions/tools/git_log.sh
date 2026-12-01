#!/usr/bin/env bash

# @describe List Git commit history.
# @option --path Optional path to narrow the history
# @option --chdir Optional directory to run from
# @option --num <INT> Optional number of commit to output
# Underlying command: `git -C log -n`
# @env LLM_OUTPUT=/dev/stdout The output path

git_log() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})
	num_opt=(${argc_num:+-n "${argc_num}"})

	if [ -n "${argc_path}" ]; then
		log="$(git "${chdir_opt[@]}" log --pretty=oneline "${num_opt[@]}" -- "${argc_path}" 2>/dev/null)"
	else
		log="$(git "${chdir_opt[@]}" log --pretty=oneline "${num_opt[@]}" 2>/dev/null)"
	fi

	if [ -n "${log}" ]; then
		printf "**Git log:**\n%s\n" "${log}" >> "${LLM_OUTPUT}"
	else
		printf "**Git log empty.**\n" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	git_log "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
