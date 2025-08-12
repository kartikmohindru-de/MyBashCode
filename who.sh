#!/bin/bash
#show 3 lines to only root user
whoami=$(whoami)
if [ "$whoami" != "root" ]; then
	echo "you are not root, exiting"
	exit 1
fi

ps -ef | head -3
