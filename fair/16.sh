#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Syntax is <$0> <number>"
    exit 1
fi

fact()
{
    x=$1
    i=1
    f=1

    while [ $i -le $x ]
    do
        f=`expr $f \* $i`
        i=`expr $i + 1`
    done

    return $f
}

echo -n "Enter value for n: "
read n

echo -n "Enter value for r: "
read r

fact $n
factn=$?

fact $r
factr=$?

nmr=`expr $n - $r`

fact $nmr
factnmr=$?

rnmr=`expr $factr \* $factnmr`

ncr=`expr $factn / $rnmr`

echo "$n C $r = $ncr"