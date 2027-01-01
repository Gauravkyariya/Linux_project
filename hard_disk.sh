#!/bin/bash

# Monitoring Hard disk space and sending alerts email.
# for email alert POSTFIX setup is important.

my_disk = $(df  | egrep -v "Filesystem|none|tmpfs" | grep "drivers" | awk '{print $5}' | tr -d %)

if [[ $my_disk -gt 80 ]]
then
        echo " Disk space s low..."
else
        echo " Disk space is good.."
fi
