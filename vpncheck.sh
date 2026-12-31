#!/bin/bash

if ip a | grep "tun0" -q; then
    echo "Your VPN is on and you're free to go!!"
else
    echo "Your VPN is off, turn it on"
    exit 1
fi
