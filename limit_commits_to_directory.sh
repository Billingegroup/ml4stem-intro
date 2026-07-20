#!/usr/bin/env bash
##!"C:\\Program Files\\Git\\usr\\bin\\bash.exe"

allowed_directory="submissions"
mapfile -t files < <(git diff --name-only --cached)
for file in "${files[@]}"; do
	if [[ "$file" != "${allowed_directory}/"* ]]; then
		echo "The file ${file} is outside of the ${allowed_directory} directory."
		echo "You may only commit changes within the ${allowed_directory} directory."
		exit 1
	fi
done
