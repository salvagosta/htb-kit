#!/bin/bash

echo "Insert machine name:"
read -r "machinename"
if [[ -z "$machinename" ]]; then
	echo "Insert the name of the machine. . ."
	exit 1
fi
if [[ -e ~/htb-machines/"$machinename" ]]; then
	read -r "machinename" "machineip" < ~/htb-machines/"$machinename"/note.md
	echo "Starting standard TCP scan, services and scripts. . ."
	echo "Please wait . . ."
	nmap "$machineip" -sV -sC -Pn > "$HOME/htb-machines/$machinename/nmap/${machinename}_scan"
	echo "Data from scan saved into machine's Nmap folder"
else
	echo "This machine does not exist, have you used newbox.sh?"
	exit 1
fi

