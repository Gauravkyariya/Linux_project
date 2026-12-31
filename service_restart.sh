#!/bin/bash
#service monitoring and automatically restart if the serice is stop.

service="nginx"

echo "checking service :- $service"
if systemctl is-active --quiet "$service"
then
        echo "system is running.."
else
        echo "system is stop... and restarting it.."
        sudo systemctl restart "$service"
        if systemctl is-active --quiet "$service"
        then
                echo "system re-restart successfully.."
        else
                echo "system fail to restart."
        fi
fi
