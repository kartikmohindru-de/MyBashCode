#!/bin/bash

function usage()
{
	echo "usage : $0 -l|--location -e -h"
	echo "exampl:"
	echo "$0 -l /etc/-e txt -s"
	exit 1
}
loc_set=0 #0 means location not set else set
stat=0 # 0 #means no stats to display else stats to display

while [ $# -gt 0 ]
do
	case $1 in
		-l|--location) 
			location="$2"
			if ! [ -d "$location" ]; then
				usage
			fi
			loc_set=1
			shift
			shift
			;;
		-e|--extension)
			ext="$2"
			shift
			shift
			;;
		-s|--stats)
			stats=1
			shift
			;;
		-h|--help)
			shift
			usage
			;;
		*)
			usage
			;;
	esac

done

if [ $loc_set -ne 1 ]; then
	location=$(pwd)
fi
echo $location
#awk gives 0 whether it finds something or not while grep gives 0 on findin and 1 for failing

if [ "$ext" != " " ]; then
	ls -l $location | awk '/^-/'| grep "\.$ext$" &>/dev/null #putting stdout in dev/null
	if [ $? -ne 0 ]; then
		echo "no file with $ext found"
		exit 2
	fi
fi

#count size of file for specific extension
ls -l $location | awk '/^-/'| grep "\.$ext$" | awk '
{ sum+=$5
  if (NR == 1){
	  min=$5
	  max=$5
	  min_name=$9
	  max_name=$9
  }
if ($5>max)
	{
		max=$5
		max_name=$9
	}
if ($5 < min) {
	min=$5
	min_name=$9
}} END{
print "sum: " sum
print "files ", NR
}'

#STATS
#awk -v helps in taking bash variables value in the awk
ls -l $location | awk '/^-/'| grep "\.$ext$" | awk -v statse=$stats -f size.awk

