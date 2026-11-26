#!/bin/bash

cat /etc/hosts | while read ip nume rest
do
    if [ -z "$ip" ] || [ "${ip:0:1}" = "#" ]; then
        continue
    fi

    raspuns=$(nslookup "$nume" 2>/dev/null)
    ip_dns=$(echo "$raspuns" | grep "Address:" | tail -n +2 | grep -E "([0-9]{1,3}\.){3}[0-9]{1,3}" | head -n 1 | awk '{print $2}')

    if [ -n "$ip_dns" ] && [ "$ip" != "$ip_dns" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
