#!/bin/bash
#exit if the arguments are not equat to 2
if [ ! $# -eq 2 ]
then
	echo "two arguments are reqquired"
	exit 1
fi

first=$1
second=$2

let result=first*second
if [ $? -ne 0 ]
then 
	echo "need 2 integers"
	exit 2
fi
echo $result

# if [[ $a -q $b && $b -eq $c ]]; then
# if [[ $a -q $b || $b -eq $c ]]; then
