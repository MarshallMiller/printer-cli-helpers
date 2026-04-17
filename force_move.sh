#!/bin/sh

usage() {
	echo "usage: $0 STEPPER_NAME DISTANCE VELOCITY"
}

if [ $# != 3 ]; then
	usage
	exit 1
fi

STEPPER="$1"
DISTANCE=$2
VELOCITY=$3

#tail -f -n 0 /tmp/klippy.log &
#tail_pid=$!

#set -x
echo "FORCE_MOVE STEPPER=\"$STEPPER\" DISTANCE=$DISTANCE VELOCITY=$VELOCITY" > /tmp/printer
#set +x

#sleep .5
#kill $tail_pid

