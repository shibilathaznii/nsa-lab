#!/bin/bash

echo "\n\n Directory of `pwd` \n"

for f in *
do
    fdatetime=`date -r $f '+%d-%m-%y %H:%M:%S'`

    if [ -d $f ]; then
        echo -e "$f \t\t <DIR> \t\t $fdatetime"

    else
        f_size=`cat $f | wc -c`

        echo -e "$f \t\t $f_size \t\t $fdatetime"
    fi
done