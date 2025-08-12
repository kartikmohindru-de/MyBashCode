#!/bin/bash
cat >> file1.txt<< EOF
r1
r2
r3
r4
r5,r6
if[[1==1]]; then
echo 1
fi
EOF
if [[ 1==1 ]]; then
echo 1>>file1.txt
fi
