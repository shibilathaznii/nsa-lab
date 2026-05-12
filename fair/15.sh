#!/bin/bash

opt=0

while [ $opt -le 8 ]
do
    clear

    echo "1. All ordinary files"
    echo "2. All directory files"
    echo "3. All special files"
    echo "4. All files readable to UGO"
    echo "5. All files writable to UGO"
    echo "6. All files executable to UGO"
    echo "7. All files rwx to owner"
    echo "8. Exit"

    echo -n "Enter option : "
    read opt

    case $opt in

    1)
        echo "Ordinary files:"
        for file in *
        do
            [ -f "$file" ] && echo "$file"
        done
        ;;

    2)
        echo "Directory files:"
        for file in *
        do
            [ -d "$file" ] && echo "$file"
        done
        ;;

    3)
        echo "Special files:"
        for file in *
        do
            [ ! -f "$file" ] && [ ! -d "$file" ] && echo "$file"
        done
        ;;

    4)
        echo "Files readable to UGO:"
        for file in *
        do
            perm=`ls -l "$file" | cut -c2-10`

            u=`echo $perm | cut -c1`
            g=`echo $perm | cut -c4`
            o=`echo $perm | cut -c7`

            if [ "$u" = "r" ] && [ "$g" = "r" ] && [ "$o" = "r" ]; then
                echo "$file"
            fi
        done
        ;;

    5)
        echo "Files writable to UGO:"
        for file in *
        do
            perm=`ls -l "$file" | cut -c2-10`

            u=`echo $perm | cut -c2`
            g=`echo $perm | cut -c5`
            o=`echo $perm | cut -c8`

            if [ "$u" = "w" ] && [ "$g" = "w" ] && [ "$o" = "w" ]; then
                echo "$file"
            fi
        done
        ;;

    6)
        echo "Files executable to UGO:"
        for file in *
        do
            perm=`ls -l "$file" | cut -c2-10`

            u=`echo $perm | cut -c3`
            g=`echo $perm | cut -c6`
            o=`echo $perm | cut -c9`

            if [ "$u" = "x" ] && [ "$g" = "x" ] && [ "$o" = "x" ]; then
                echo "$file"
            fi
        done
        ;;

    7)
        echo "Files rwx to owner:"
        for file in *
        do
            perm=`ls -l "$file" | cut -c2-10`

            u1=`echo $perm | cut -c1`
            u2=`echo $perm | cut -c2`
            u3=`echo $perm | cut -c3`

            if [ "$u1" = "r" ] && [ "$u2" = "w" ] && [ "$u3" = "x" ]; then
                echo "$file"
            fi
        done
        ;;

    8)
        exit 0
        ;;

    *)
        echo "Invalid option"
        ;;
    esac

    echo
    echo "Press Enter to continue..."
    read
done