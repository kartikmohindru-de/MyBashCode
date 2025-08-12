#!/bin/bash 
number=5

res2=$(( number + 5 ))
res3=$[ number+5 ]
let res4=number+5
res5=`expr $number + 5`
res6=$(expr $number + 5)
res7=`echo "$number*1.9"|bc`
echo $res1
echo $res2
echo $res3
echo $res4
echo $res5
echo $res6
echo $res7
