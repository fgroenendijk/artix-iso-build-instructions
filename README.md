# Build a new artix iso

## Start the buildiso process

  buildiso -p plasma -i openrc -q

## To add packages or edit files

    buildiso -p plasma -x

## To add wipe instructions and show with every login:

    cp etc/profile.d/* /var/lib/artools/buildiso/plasma/artix/rootfs/etc/profile.d

## Chroot into the rootfs to make changes

    artix-chroot /var/lib/artools/buildiso/plasma/artix/rootfs

## Inside chroot

#### Update pacman

    sed -i '/CheckSpace/s/^/##/' /etc/pacman.conf
    pacman-key --init
    pacman-key --populate artix
    pacman -Syuu artix-keyring --noconfirm
    pacman-key --refresh-keys

#### Install packages

    pacman -Sy \
      nvme-cli \
      libnvme \
      hdparm \
      smartmontools \
      testdisk \
      sysstat \
      gparted

#### Cleanup

    ## Clear all logs
    find /var/log -type f -exec truncate -s 0 {} \;
    rm -f /var/log/*.gz /var/log/*.old /var/log/*.1

    ## Clear pacman cache
    pacman -Scc --noconfirm
    rm -rf /var/cache/pacman/pkg/*

    ## Clear bash history for all users
    find /home /root -name '.bash_history' -exec truncate -s 0 {} \; 2>/dev/null || true

## To continue building the iso

#### Build rootfs system

    buildiso -p plasma -sc

#### Build boot files

    buildiso -p plasma -bc

#### Create the iso

    buildiso -p plasma -zc

#### Write the iso to a disk

    sudo dd bs=4M if=~/artools-workspace/iso/plasma/artix*.iso status=progress oflag=sync of=/dev/sdX

## Test the usb drive

    sudo qemu-system-x86_64 -m 2G -smp 2 -enable-kvm \
      -drive file=/dev/sdX,if=virtio,format=raw \
      -boot menu=on -serial stdio

## References

    https://wiki.artixlinux.org/Main/InstallationUsingBuildiso
