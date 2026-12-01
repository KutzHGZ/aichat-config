#!/usr/bin/env bash

# @describe Revert file changes.
# @option --path! The file path to revert
# @option --chdir Optional directory to run from
# Underlying command: `git -C restore`
# @env LLM_OUTPUT=/dev/stdout The output path

git_restore() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if git "${chdir_opt[@]}" restore -- "${argc_path}" 2>/dev/null; then
		printf "**Changes restored:** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	else
		printf "**Failed to restore:** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	git_restore "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
