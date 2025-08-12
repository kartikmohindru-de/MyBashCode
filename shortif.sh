#!/bin/bash
[ -f $1 ] && echo "file exist" || echo "file do not exist"
# any statement followed by && will be executed if exit status of previous statement is 0
# any statement followed by || will be execute if exit status of previous statement is not equal to 0
