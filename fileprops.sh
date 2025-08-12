#!/bin/bash
#write a script that will work with files properties
# -f or -- file will provide info abput number of liones ,words and characters
# -h or --help wull provode syntaxs

while [ $# -gt 0 ]
do
case "$1" in
	-h|--help)
		echo "Usage :$0 [-h] [--help] [-f file] [--file file]"
		exit 1
		shift #throw awat parameter value
		;;
	-f|--file)
		File=$2
		if ! [ -f "$File" ]; then
			echo "FIle does not exists"
			exit 2
		fi
		Lines=$(cat "$File" | wc -l)
		Words=$(cat "$File" | wc -w)
		Characters=$(cat "$File" | wc -m)
		echo $Lines
		echo $Words
		echo $characters
		shift #throw away parameter's argument
		shift #rhows away value
		;;
	* )
		echo "Usage :$0 [-h] [--help] [-f file] [--file file]"
                exit 1
		;;
esac

done


