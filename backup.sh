#!/bin/bash
src="site"
prefix="backup"

if [ ! -d "$src" ]; then
	echo "Error, there no src"
	exit 1
fi
name="${prefix}_$(date +%F).tar.gz"
tar -czf "$name" "$src"

count=$(ls "$src" | wc -l)
echo "The archive $name created. Files name: $count"

