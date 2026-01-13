#!/bin/sh
aerospace list-monitors --focused | grep "^2"
if [ $? == 0 ]; then
    aerospace workspace next --wrap-around
    exit
fi
aerospace focus-monitor 2
