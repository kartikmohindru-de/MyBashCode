#!/bin/bash
while getopts a:b:cd param; do
	case $param in
		a) echo "parameter a whith $OPTARG"
			;;
		b) echo "parameter b with $OPTARG"
			;;
		c) echo "parameter c"
			;;
		d) echo "parameter d"
			;;
		* ) echo "not a valid one"
			;;
	esac
done
