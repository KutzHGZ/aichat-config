#!/usr/bin/env bash

# @describe Display working-tree unstaged changes as a patch block.
# @option --path Optional path to narrow the working tree
# @option --chdir Optional directory to run from
# Underlying command: `git -C diff`
# @env LLM_OUTPUT=/dev/stdout The output path

git_diff() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if [ -n "${argc_path}" ]; then
		gtdiff="$(git "${chdir_opt[@]}" diff -- "${argc_path}" 2>/dev/null)"
	else
		gtdiff="$(git "${chdir_opt[@]}" diff 2>/dev/null)"
	fi

	if [ -n "${gtdiff}" ]; then
		printf "**Git diff:**\n%s\n" "${gtdiff}" >> "${LLM_OUTPUT}"
	else
		printf "**Git diff empty.**\n" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	git_diff "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
