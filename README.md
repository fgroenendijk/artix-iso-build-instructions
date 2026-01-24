# Build a new artix iso

## Start the buildiso process

    buildiso -p plasma -i openrc -q

## To add packages or edit files

    buildiso -p plasma -x

## Chroot into the rootfs to make changes

    artix-chroot /var/lib/artools/buildiso/plasma/artix/rootfs

## Inside chroot

### Update pacman keystore

    sed -i '/CheckSpace/s/^/##/' /etc/pacman.conf
    pacman-key --init
    pacman-key --populate artix
    pacman -Syuu artix-keyring --noconfirm
    pacman-key --refresh-keys

### Install packages

    pacman -Sy \
      nvme-cli \
      libnvme \
      hdparm \
      smartmontools \
      testdisk \
      sysstat \
      gparted

### Add documentation to desktop

Place the file you want to add to the desktop in:

    sudo cp WIPE_INSTRUCTIONS.txt /var/lib/artools/buildiso/plasma/artix/livefs/usr/share/doc/artix

Add to the desktop items:

    sudo vim /var/lib/artools/buildiso/plasma/artix/livefs/usr/bin/desktop-items

Add the line below to desktop-items:

    cp $docs/WIPE_INSTRUCTIONS.txt "$xdg"/WIPE_INSTRUCTIONS.txt

### Cleanup

#### Clear all logs

    find /var/log -type f -exec truncate -s 0 {} \;
    rm -f /var/log/*.gz /var/log/*.old /var/log/*.1

#### Clear pacman cache

    pacman -Scc --noconfirm
    rm -rf /var/cache/pacman/pkg/*

#### Clear bash history for all users

    find /home /root -name '.bash_history' -exec truncate -s 0 {} \; 2>/dev/null || true

## To continue building the iso

### Build rootfs system

    buildiso -p plasma -sc

### Build boot files

    buildiso -p plasma -bc

### Create the iso

    buildiso -p plasma -zc

### Optionally testing the iso before writing

  sudo qemu-system-x86_64 -enable-kvm -m 2G -smp 2 \
    -cdrom ~/artools-workspace/iso/plasma/artix*.iso -serial stdio

### Write the iso to a disk

    sudo dd bs=4M if=~/artools-workspace/iso/plasma/artix*.iso status=progress oflag=sync of=/dev/sdX

## Test the usb drive

    sudo qemu-system-x86_64 -m 2G -smp 2 -enable-kvm \
      -drive file=/dev/sdX,if=virtio,format=raw \
      -boot menu=on -serial stdio

## References

    https://wiki.artixlinux.org/Main/InstallationUsingBuildiso
