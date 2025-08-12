#!/bin/bash

#create script for printing files with line numbers

Filename=$1
count=1
while read line
do
	echo "$count: $line" #we can use any other variable in while instead of line but its a convention
	let count++
done < "$Filename" #feeding files data into the loop or line variable
#another way to achieve it
cat $Filename |
while read line
do
        echo "$count: $line" #we can use any other variable in while instead of line but its a convention
        let count++
done
#As IFS is having space as default separator it will cause issue in first aproach when quotation marks are not used  as it will separate name into 2 words.
#IFS=$'\n' changing to only new line
