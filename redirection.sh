#!/bin/bash

cat variables.sh>redirectexample.txt
cat variables.sh 1>stdoutpuredirection.txt
cat variable.sh 2> errordirection.txt
cat variables.sh &>redirectsboth.txt
#>> appends the data
wc -l<variables.sh #same as wc -l variables.sh
#**************piping
cat variables.sh|head -5|tail -3|wc -l
ls %l>output.txt 2>error.txt #moves error outputs of the command to error.txt
ls %l >output.txt 2>&1
