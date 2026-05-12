#!/bin/bash

if [ $# -gt 1 ]; then
    echo "Syntax error"
    exit 1
fi

if [ $# -eq 0 ]; then
    echo "Enter 1st number:"
    read a

    echo "Enter 2nd no:"
    read b

    echo "Enter 3rd no:"
    read c
fi

if [ `expr $a + $b` -le $c -o `expr $a + $c` -le $b -o `expr $b + $c` -le $a ]; then
    echo "$a $b $c cannot be sides of a triangle"

else
    echo "$a $b $c can be sides of a triangle"

    if [ $a -eq $b -a $b -eq $c ]; then
        echo "Equilateral triangle"

    elif [ $a -eq $b -o $b -eq $c -o $a -eq $c ]; then
        echo "Isosceles triangle"

    else
        echo "Scalene triangle"
    fi
fi