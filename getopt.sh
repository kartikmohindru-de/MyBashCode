#!/bin/bash

opts=$(getopt -o a::b:cde --long File::,name:,help -- "$@") #-- $@ tells which arguments need to be parsed to getopt.
eval set -- "$opts" #changes all the args 
echo "All args after getopt: $@"
while [ $# -gt 0 ]
do 
	case "$1" in
		-a) echo "parameter with argument $2"
			shift 2
			;;
		-b) echo "parameter b selected with argument $2"
			shift 2
			;;
		-c) echo "c selected"
			shift
			;;
		-d) echo "d selected"
                        shift
                        ;;
-e) echo "e selected"
                        shift
                        ;;
		--file) echo "parameter file with values $2"
			shift 2
			;;
		--name) echo "name with avalue $2"
			shift 2
			;;
		--help) echo "help selected"
			shift
			;;
		*) shift ;;
	esac
done
