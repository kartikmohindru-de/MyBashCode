#!/bin/bash

var=$(awk '{print $1}' table.txt)
echo  $var
#search pattern
var2=$(cat table.txt | awk '/kk/ {print $1 " " $3}') # /regular expression/
echo $var2
var3=$(cat table.txt | awk '!/name/ {print $0}') #here we have used exclamation before column name to avoid header printing
echo $var3
var4=$(cat table.txt | awk '!/name/ {print $0}'| awk '/IT/ {print $0}') #previous awk omitted headers and then its output moved to swecond awk which is searching for IT word pattern
echo $var4
awk '{if ($1 == "cc") {print $0}}' table.txt
#var5= $(awk '{if ($1 == "cc") {print $0}}' table.txt)
#will search for string value kk in a particular column or field here it is doing for $1 that is first field.
awk '{print NF}' table.txt #max number of field
awk '{print $NF}' table.txt
awk '{print $(NF-1)}' table.txt
echo "no of records"
awk '{print NR}' table.txt #no of records/line number
awk 'END {print NR}' table.txt
awk 'BEGIN{FS="age"} {print $1}' table.txt #changing Valus of field separator form space to any value we want
awk 'BEGIN{RS=":"} {print $1}' table.txt #changing Valus of field separator form space to any value we want
echo "No.of lines count"
awk 'BEGIN{RS="\n"; count=0} {count++} {print NR, count}' table.txt
#there is a difference between the two
awk 'BEGIN{RS="\n"; count=0} {count++} END{print NR, count}' table.txt
awk '{if ($1=="kk"){print $0}}' table.txt
