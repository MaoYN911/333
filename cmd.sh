#! /bin/sh
end()
{
	rm ${fifo}
	exit 0
}
fifo=/tmp/$1.cmd
mkfifo $fifo
trap end SIGINT
trap end SIGTERM
trap "" SIGPIPE
while read line;do
    echo "${line}" >>${fifo}
done
rm $fifo
