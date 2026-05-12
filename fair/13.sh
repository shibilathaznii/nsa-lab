#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage <$0> <word> <file>"
fi

word=$1
shift

count=0

while [ $# -ne 0 ]
do
    for wd in `cat $1`
    do
        if [ "$wd" = "$word" ]; then
            count=$((count + 1))
        fi
    done

    shift
done

echo "no: of occurrence of words = $count"