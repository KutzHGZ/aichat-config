#!/usr/bin/env bash

# @describe Add (stage) the file or directory for commit.
# @option --path! The path of the file or directory
# @option --chdir Optional directory to run from
# @flag --unstage Restore (unstage) the file or directory
# Underlying command: `git -C add` or `git -C restore --staged`
# @env LLM_OUTPUT=/dev/stdout The output path

git_add() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if git "${chdir_opt[@]}" add -- "${argc_path}" 2>/dev/null; then
		printf "**Added (staged):** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	else
		printf "**Failed to add (stage):** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	fi

	return 0
}

git_restore_staged() {
	chdir_opt=(${argc_chdir:+-C "${argc_chdir}"})

	if git "${chdir_opt[@]}" restore --staged -- "${argc_path}" 2>/dev/null; then
		printf "**Restore (unstaged):** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	else
		printf "**Failed to restore (unstage):** %s\n" "${argc_path}" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	if [ "${argc_unstage}" != "true" ] && [ "${argc_unstage}" != "1" ]; then
		git_add "$@"
	else
		git_restore_staged "$@"
	fi
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
