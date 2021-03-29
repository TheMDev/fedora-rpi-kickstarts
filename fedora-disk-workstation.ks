%include fedora-disk-base.ks
%include fedora-disk-xbase.ks
%include fedora-workstation-common.ks

part btrfs.007 --fstype="btrfs" --size=8704
btrfs none --label=fedora btrfs.007
btrfs /home --subvol --name=home LABEL=fedora
btrfs / --subvol --name=root LABEL=fedora

%packages
-initial-setup
-initial-setup-gui
gnome-initial-setup
anaconda-webui

%end
