#! /bin/sh

if [ $# -eq 6 ];then

	if [ "$1" = "ping" ];then
	    ping  $2 "-s" $4 "-c" $5 "-I" $3 
	    exit 0
	elif [ "$1" = "trace" ];then
	    traceroute $2 "-n" "-w" "3" "-s" $6
	    exit 0
	elif [ "$1" = "ping,trace" ];then
	    ping  $2 "-s" $4 "-c" $5 "-I" $3 
	    echo 
	    traceroute $2 "-n" "-w" "3"  "-s" $6
	    exit 0
	fi
else

	if [ "$1" = "ping" ];then
	    ping  $2 -s $3 "-c" $4
	    exit 0
	elif [ "$1" = "trace" ];then
	    traceroute $2 "-n" "-w" "3" 
	    exit 0
	elif [ "$1" = "ping,trace" ];then
	    ping  $2 "-s" $3 "-c" $4
	    echo 
	    traceroute $2 "-n" "-w" "3" 
	    exit 0
	fi
 
fi  