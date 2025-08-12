#!/bin/bash

i=2
echo 1

while [ $i -lt 100 ]
do
	let r=$i%2
	if [ $r -ne 0 ]; then
		echo $i
	fi
	let i=$i+1;
done

for i in {1..5}; do
	echo $i
done
