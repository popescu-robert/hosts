#!/bin/bash

host="$1"
ip="$2"
dns="$3"

IFS="." read -r a b c d <<< "$ip"

if [ -z "$a" ] || [ -z "$b" ] || [ -z "$c" ] || [ -z "$d" ] || \
   [ "$a" -gt 255 ] || [ "$b" -gt 255 ] || [ "$c" -gt 255 ] || [ "$d" -gt 255 ]; then
    echo "IP invalid: $ip"
    exit 1
fi

ip_dns=$(dig +short @"$dns" "$host" A | head -n 1)

if [ "$ip" = "$ip_dns" ]; then
    echo "ok, $host are $ip pe DNS $dns"
else
    echo "diferit, $host are $ip, DNS $dns este: $ip_dns"
fi
echo "STUDENT A"

