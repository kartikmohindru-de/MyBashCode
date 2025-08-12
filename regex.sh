#!/bin/bash
#101 regex follow this website
#${bash_rematch[0]} outputs the matching part of string with regex
var1=$1
#ip address regex 127.0.0.1
regex="[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[[:digit:]]{1,3}"

echo $regex
if [[ $var1 =~ $regex ]]; then
	echo we have a ip
fi
ip=${BASH_REMATCH[0]}
echo $ip

#find if ip is reachable
ping -c4 $ip #will send 4 packets as c is used with 4
if [ $? -eq 0 ]; then
	echo alive
else
	echo dead
fi

