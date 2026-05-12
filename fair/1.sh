#!/bin/bash

h=`date +%H`
echo "current hour : $h"

user=`whoami`
echo "I am $user"

if [ $# -ne 1 ]; then
    echo "Input error"
    exit 1
fi

hr=$1

if [ $hr -gt 0 -o $hr -le 12 ]; then
    echo "Hello good morning $user"

elif [ $hr -gt 12 -o $hr -le 16 ]; then
    echo "Hello good afternoon $user"

elif [ $hr -gt 16 -o $hr -le 20 ]; then
    echo "Hello good evening $user"

else
    echo "Good night $user"
fi