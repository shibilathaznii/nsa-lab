```bash id="p4x7m9"
#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Syntax is <$0> <file1> <file2>"

elif [ -f $1 -a -f $2 ]; then
    cmp $1 $2 > /dev/null

    if [ $? -eq 0 ]; then
        echo "The file $1 and $2 are same"

        rm -rf $1

        echo "The file $1 deleted"

    else
        echo "Files $1 and $2 are not same"
    fi

else
    echo "File does not exist or the specified file is not an ordinary file"
fi
```
