#!/usr/bin/env bash

# @describe Search the pattern in the file contents or recursively in the directory.
# @option --path! The path of the file or directory
# @option --pattern! Regular expression pattern to match
# @flag --code Filter files to only match code (use ripgrep backend if available)
# Underlying command: `grep -I -i -E` or `rg -i` for code search
# @env LLM_OUTPUT=/dev/stdout The output path

fs_grep() {
	# Using ripgrep for code search
	if [ "${argc_code}" = "true" ] || [ "${argc_code}" = "1" ]; then
		if command -v rg >/dev/null 2>&1; then
			match="$(rg -i -e "${argc_pattern}" "${argc_path}" 2>/dev/null)"
		fi
	fi

	if [ -z "${match}" ]; then
		# Using GNU grep to search every file or as a fallback
		if [ -d "${argc_path}" ]; then
			match="$(grep -I -i -E -e "${argc_pattern}" -r "${argc_path}" 2>/dev/null)"
		elif [ -f "${argc_path}" ]; then
			match="$(grep -I -i -E -e "${argc_pattern}" "${argc_path}" 2>/dev/null)"
		fi
	fi

	if [ -n "${match}" ]; then
		printf "**Pattern found in:**\n%s\n" "${match}" >> "${LLM_OUTPUT}"
	else
		printf "**Pattern not found.**\n" >> "${LLM_OUTPUT}"
	fi

	return 0
}

main() {
	fs_grep "$@"
}

# See https://github.com/sigoden/argc
eval "$(argc --argc-eval "$0" "$@")"
