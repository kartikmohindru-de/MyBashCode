#!/bin/bash
#for provide file print the summary of what permission use has granted
echo $1
file=$1
echo $file
#if the file exists
if [ -f $file ]; then
	var_read="No"
	var_write="No"
	var_exe="No"

	if [ -r $file ]; then
		var_read="yes"
	fi
	if [ -w $file ]; then
		var_write="yes"
	fi
	if [ -x $file ]; then
		var_exe="yes"
	fi

	echo " file is readable : $var_read writeable : $var_write executable :$var_exe"
else
	if [ -d $file ]; then
		echo "it is a directory"
	else
	echo "file does not exist"
	fi
fi

