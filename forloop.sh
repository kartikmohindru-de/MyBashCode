#!/bin/bash

for FILE in *.txt
do 
	echo $(date) >> $FILE
done

for i in {1..5}; do
        echo $i
done

for i in $(seq 1 5);
do
	echo $i
done

for ((i=1;i<=5;i++)); do
	echo $i
done
