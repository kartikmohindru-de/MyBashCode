!#/bin/bash
# ? single character
# * any number of character
# [] single char from range
# {} have comma separated characters that can be matched
#[:upper:]
#[:lower:]
#[:alpha:]
#[:digit:]
#[:alnum:]
#[:space:]
<< examples
ls file[1-9].txt
ls file[1-9].{txt,img}
ls file{[5-9],[1][0-5]}.txt #file 5 to 15
ls *.img
rem file{[1][3-9],[2][0,1]}
ls *.t?? #having 3 word extension starting with t
examples
prod=/home/kk/prod
if [ $# -ne 1 ]; then
	echo "only one argument is required for $0 detinatipn path"
	exit 1
fi
echo $prod
destination=$1
if [[ $destination != */backup ]]; then
 echo wrong destination path, it should end with backup
 echo destination check failed
 exit 2
fi
echo $destination
Date=$(date +%Y-%m-%d)
mkdir -p $destination/$Date

cp $prod/*.pdf $destination/$Date

if [ $? -eq 0 ]; then
	echo backup ok
else
	echo backup failed
fi

