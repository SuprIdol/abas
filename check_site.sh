#!/bin/bash
port=8080
pages="index.html about.html missing.html"

for page in $pages; do
	code=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:$port/$page")
	if [ "$code" -eq 200 ]; then
		echo "$page: $code - OK"
	else
		echo "$page: $code - ERROR"
	fi
done
