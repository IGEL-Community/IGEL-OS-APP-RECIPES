#!/bin/bash
#set -x
#trap read debug

ACTION="snx_rs_postinst"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Start"

echo "Finished"