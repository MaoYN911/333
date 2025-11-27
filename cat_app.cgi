#! /bin/sh
echo "Content-type:text/html;charset=UTF-8"
echo "Cache-Control:private,max-age=0;"
echo 

fpath=/tmp/$1
if [ -p $fpath ];then
    echo -n "{\"result\":\""
    cat $fpath
    echo -n "\"}"
else
    echo -n "{\"result\":\"<\"}"
fi

