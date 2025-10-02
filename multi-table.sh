#!/bin/sh
if [ $# -ne 2 ]; then
    echo "Invalid input"
    exit 1
elif [ $1 -le 0 ] || [ $2 -le 0 ]; then
    echo "Input must be greater than 0"
    exit 1
fi
for i in $(seq 1 $1)
do
    for j in $(seq 1 $2)
    do
        result=`expr $i \* $j`
        printf "%d*%d=%-3d " $i $j $result
    done
    echo ""
done
exit 0
