#!/bin/bash
# Global disk wiping instructions for all users
if [ "$PS1" ]; then
  echo "Welcome!"
  echo
  echo "------------------------------------------"
  echo " Detecting Disk Types"
  echo "------------------------------------------"
  echo " To list non-rotational (SSD or NVMe) disks:"
  echo "     lsblk -d -o NAME,ROTA | grep ' 0$'"
  echo
  echo " To list rotational (HDD) disks:"
  echo "     lsblk -d -o NAME,ROTA | grep ' 1$'"
  echo
  echo "------------------------------------------"
  echo " NVMe Disks"
  echo "------------------------------------------"
  echo " NVMe disks usually start with: /dev/nvme"
  echo " To wipe an NVMe disk, use:"
  echo "     nvme format /dev/nvmeXn1 --ses=1"
  echo
  echo "------------------------------------------"
  echo " SATA SSDs"
  echo "------------------------------------------"
  echo " Check before wiping if a SATA SSD is frozen:"
  echo "     hdparm -I /dev/sdX | grep frozen"
  echo " It should say: 'not frozen'"
  echo " If it says 'frozen', suspend the PC and resume to unfreeze it."
  echo
  echo " Check if the SATA SSD supports secure erase:"
  echo "     hdparm -I /dev/sdX | grep Security"
  echo
  echo " If secure erase is supported, erase with:"
  echo "     hdparm --user-master u --security-erase password /dev/sdX"
  echo
  echo "------------------------------------------"
  echo " HDDs (Rotational Disks)"
  echo "------------------------------------------"
  echo " To wipe an HDD securely, run:"
  echo "     shred -v -n 3 -z /dev/sdX"
  echo
  echo "------------------------------------------"
  echo " Notes:"
  echo " - '/dev/sdX' refers to your specific disk (e.g., /dev/sda)"
  echo
  echo " ⚠️  WARNING: Triple-check disk names before running!"
  echo "------------------------------------------"
  echo
fi