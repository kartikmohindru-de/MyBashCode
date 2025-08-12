#!/bin/bash
f1(){
	f2(){
		echo "inside the func" >>f2.txt
	}

echo "inside the func"1 >>f1.txt
}

f1
echo "completed"

