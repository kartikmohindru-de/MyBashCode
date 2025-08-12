#!/bin/bash
IFS="," #changes intenal fielf separator to ,
echo "SCRIPT NAME: $0"
echo "First Argument : $1"
echo "Second Argument : $2"
echo "All aarguments with \$@ :$@"
echo "arguments count with \$# :$#"
echo "arguments count with \$* :$*"

