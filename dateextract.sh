#!/bin/bash
var="abcdef16-08-2020.csv"
var2=awk'/[0-9]{2}\-[0-9]{2}\-[0-9]{4}/{Print $1}' "$var"
echo var2
