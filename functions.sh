#!/bin/bash
function addition {
	local first=$1
	local second=$2
	let result=first+second
	echo $result
	let first++
	let second++
}

	echo "first no"
	read first
	echo "second no"
	read second
	addition $first $second

	echo $first
	echo $second
	echo $result
