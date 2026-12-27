#!/bin/bash

echo "Insert machine name:"
read "machinename"
if [[ -e ~/htb-machines/"$machinename" ]]; then
	read "machinename" "machineip" < ~/htb-machines/"$machinename"/note.md
	echo "Found it!" #this has to be deleted once the correct function is implemented
else
	echo "This machine doesn't exist, have you used newbox.sh?"
	exit 1
fi
