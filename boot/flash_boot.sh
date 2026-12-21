#!/bin/bash

if  [ $# -ne 1 ]; then
  echo "Usage: $0 <boot-image>"
  exit 1
fi

echo "Flashing boot image: $1"

fastboot erase boot
fastboot flash boot $1
fastboot reboot