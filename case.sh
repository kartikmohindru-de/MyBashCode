#!/bin/bash
# read data from users and make them option to recheck if data provided are correct
echo -n "Enter your name"
read name
echo -n "Age"
read age
echo -n "enter your department"
read department

echo "You have entered following:"
echo "name: $name"
echo "age: $age"
echo "department: $department"
check=0
while [ $check -eq 0 ]
do 

echo -n "Is that correct?[Y/N]"
read answer
case $answer in
	"Y"|"y")
		echo "name: $name" >>emp.txt
		echo "age: $age">> emp.txt
		echo "department: $department">>emp.txt
		echo "data is saved to emp.txt file"
		check=1
		;;
N|n )
		echo "nothing to save run the script again"
		check=1
		;;
	* )
		echo "wrong answer provided"
		;;
esac
done
