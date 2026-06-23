#! /bin/bash

THEMES=( $(ls themes) )
theme_file="themes/theme.css"

if [ "$#" -eq 0 ]; then
	echo "available themes:"
	echo "${THEMES[@]}"
	echo "usage: ./theme.sh [selected_theme]/[int]"
	exit 0
fi

symlink() {
	if [ "$1" -eq "$1" ] 2>/dev/null; then
		echo "setting theme ${THEMES[$1]}"
		ln -s "$(pwd)/themes/${THEMES[$1]}" "$(pwd)/$theme_file"
	else
		if [ -f "themes/$1" ]; then
			echo "setting theme $1"
			ln -s "$(pwd)/themes/$1" "$(pwd)/$theme_file"
		else
			echo "error: could not find theme $1"
		fi
	fi
}

if [ ! -f $theme_file ]; then
	symlink $1
elif [[ -L $theme_file ]]; then
	rm themes/theme.css
	symlink $1
else
	echo "could not replace themes/theme.css. Is it not a symlink?"
fi
