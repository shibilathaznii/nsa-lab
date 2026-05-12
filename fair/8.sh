#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Syntax is <$0> <filename>"
    exit 1
fi

if [ -d $1 ]; then
    echo "$1 is a directory"
    exit 2
fi

cp $1 file

l=`cat file | wc -l`

newfname="$1new"

rm $newfname 2> /dev/null

while [ $# -ge 1 ]
do
    tail -n 1 file >> $newfname

    l=`expr $l - 1`

    head -n $l file > tmp

    mv tmp file
done

echo "reversed file stored in $newfname"