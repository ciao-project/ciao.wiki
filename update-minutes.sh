#!/bin/bash

url=$1
fileprefix=$2
date=$3
minutes=Weekly-Meeting-$date.md

echo "getting files from $url/$fileprefix" 

wget $url/$fileprefix.txt
wget $url/$fileprefix.log.txt

printf "\n\n##Minutes\n" >> $minutes
cat $fileprefix.txt >> $minutes

printf "\n###Full IRC Log\n\n" >> $minutes

while IFS= read line
do
	printf "    $line\n" >> $minutes
done <"$fileprefix.log.txt"
