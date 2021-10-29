# fedora-disk-base.ks
#
# Defines the basics for all kickstarts in the fedora-live branch
# Does not include package selection (other then mandatory)
# Does not include localization packages or configuration
#
# Does includes "default" language configuration (kickstarts including
# this template can override these settings)

text
lang en_US.UTF-8
keyboard us
timezone US/Eastern
selinux --enforcing
firewall --enabled --service=mdns
services --enabled=sshd,NetworkManager,chronyd
network --bootproto=dhcp --device=link --activate
rootpw --lock --iscrypted locked
shutdown

clearpart --none --disklabel=msdos
bootloader --location=none --disabled

part /boot --fstype="vfat" --size 512 --label=BOOT --asprimary

# make sure that initial-setup runs and lets us do all the configuration bits
firstboot --reconfig

%include fedora-repo.ks

%packages
@core
@standard
@hardware-support

kernel
kernel-rpi4
kernel-rpi5
# remove this in %post
dracut-config-generic
-dracut-config-rescue
# install tools needed to manage and boot arm systems
@arm-tools
chrony
bcm283x-firmware
bcm434xx-firmware
initial-setup
# Intel wireless firmware assumed never of use for disk images
-iwl*
-ipw*
-usb_modeswitch
-generic-release*

# make sure all the locales are available for inital-setup and anaconda to work
glibc-all-langpacks

%end

%post

# Find the architecture we are on
arch=$(uname -m)

releasever=$(rpm --eval '%{fedora}')
rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-fedora-$releasever-primary
echo "Packages within this disk image"
rpm -qa --qf '%{size}\t%{name}-%{version}-%{release}.%{arch}\n' |sort -rn

# remove random seed, the newly installed instance should make it's own
rm -f /var/lib/systemd/random-seed

# The enp1s0 interface is a left over from the imagefactory install, clean this up
rm -f /etc/NetworkManager/system-connections/*.nmconnection

dnf -y remove dracut-config-generic

# Remove machine-id on pre generated images
rm -f /etc/machine-id
touch /etc/machine-id

# Note that running rpm recreates the rpm db files which aren't needed or wanted
rm -f /var/lib/rpm/__db*

# Those are from the copr with the following modifications:
# +skip_if_unavailable=False
# +priority=50
# updates-testing repo added to keep:
#  dnf install/update --enable-repo=updates-testing\*
# working
cat <<'EOF' >/etc/yum.repos.d/kernel-rpi.repo
[kernel-rpi]
name=Copr repo for kernel-rpi owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/kernel-rpi/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/kernel-rpi/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
priority=50

[updates-testing-kernel-rpi]
name=Copr repo for kernel-rpi-testing owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/kernel-rpi-testing/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/kernel-rpi-testing/pubkey.gpg
repo_gpgcheck=0
enabled=0
enabled_metadata=1
priority=50
EOF

cat <<'EOF' > /etc/yum.repos.d/bcm283x-firmware-rpi.repo
[bcm283x-firmware-rpi]
name=Copr repo for bcm283x-firmware-rpi owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm283x-firmware-rpi/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm283x-firmware-rpi/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
priority=50

[updates-testing-bcm283x-firmware-rpi]
name=Copr repo for bcm283x-firmware-rpi owned by dwrobel - testing
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm283x-firmware-rpi/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm283x-firmware-rpi/pubkey.gpg
repo_gpgcheck=0
enabled=0
enabled_metadata=1
priority=50
EOF

cat <<'EOF' > /etc/yum.repos.d/bcm434xx-firmware-rpi.repo
[bcm434xx-firmware-rpi]
name=Copr repo for bcm434xx-firmware-rpi owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm434xx-firmware-rpi/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm434xx-firmware-rpi/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
priority=50

[updates-testing-bcm434xx-firmware-rpi]
name=Copr repo for bcm434xx-firmware-rpi owned by dwrobel - testing
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm434xx-firmware-rpi/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm434xx-firmware-rpi/pubkey.gpg
repo_gpgcheck=0
enabled=0
enabled_metadata=1
priority=50
EOF

cat <<'EOF' > /etc/yum.repos.d/pykickstart.repo
[pykickstart]
name=Copr repo for pykickstart owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/pykickstart/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/pykickstart/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
priority=50

[updates-testing-pykickstart]
name=Copr repo for pykickstart owned by dwrobel - testing
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/pykickstart/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/pykickstart/pubkey.gpg
repo_gpgcheck=0
enabled=0
enabled_metadata=1
priority=50
EOF

cat <<'EOF' > /etc/yum.repos.d/livecd-tools.repo
[livecd-tools]
name=Copr repo for livecd-tools owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/livecd-tools/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/livecd-tools/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
priority=50

[updates-testing-livecd-tools]
name=Copr repo for livecd-tools owned by dwrobel
baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/livecd-tools/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=False
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/dwrobel/livecd-tools/pubkey.gpg
repo_gpgcheck=0
enabled=0
enabled_metadata=1
priority=50
EOF

echo "coherent_pool=16M dwc_otg.lpm_enable=0 earlyprintk console=serial0,115200 console=tty1 root=/dev/mmcblk0p2 rootfstype=btrfs rootflags=subvol=root ro fsck.repair=yes rootwait libahci.ignore_sss=1 raid=noautodetect nortc selinux=0 usbhid.mousepoll=0" >/boot/efi/cmdline.txt

cat <<EOF >>/boot/config.txt
# https://www.raspberrypi.org/documentation/configuration/config-txt/README.md
EOF

target_cpu=$(rpm --eval '%{_target_cpu}')
if [ "${target_cpu}" == "aarch64" ]; then
	cat <<-EOF >>/boot/config.txt
	
	# use 64-bit kernel (kernel8.img)
	arm_64bit=1
	EOF
fi

cat <<EOF >>/boot/config.txt

os_prefix=/efi/

# Use eXtended firmware by default
start_x=1

# Enable serial console
dtoverlay=pi3-disable-bt
enable_uart=1

# Based on: https://github.com/raspberrypi/linux/blob/rpi-4.19.y/arch/arm/boot/dts/overlays/gpio-fan-overlay.dts
dtoverlay=gpio-fan,temp=65000

# Realtime clock module
# Note: do not forget to desolder SDL/SDL pull-up resistors!
# dtoverlay=i2c-rtc,ds1307

# Enable audio (loads snd_bcm2835) and hardware watchdog
dtparam=audio=on,watchdog=on

# To mute SDHCI REGISTER DUMP when run from USB storage
# Based on: https://github.com/raspberrypi/linux/issues/3657#issuecomment-638764047
# dtparam=sd_poll_once

# Gadget mode
# dtoverlay=dwc2

[pi4]
# Automatically load overlays for detected cameras
camera_auto_detect=1

# Automatically load overlays for detected DSI displays
display_auto_detect=1

# Enable DRM VC4 V3D driver
dtoverlay=vc4-kms-v3d

# Allows the default turbo-mode clock to be increased from 1.5GHz to 1.8GHz
# Based on https://www.raspberrypi.com/documentation/computers/config_txt.html#arm_boost-raspberry-pi-4-only
arm_boost=1

disable_overscan=1

[pi5]
# Automatically load overlays for detected cameras
camera_auto_detect=1

# Automatically load overlays for detected DSI displays
display_auto_detect=1

# Enable DRM VC4 V3D driver
dtoverlay=vc4-kms-v3d

disable_overscan=1
EOF

# The "/usr/lib/kernel/install.d/10-devicetree.install" script from uboot-tools package prevents older kernel packages from being removed cleanly during update:
#   Erasing          : kernel-core-5.10.35-1.rpi.fc33.armv7hl
#   warning: file /lib/modules/5.10.35-1.rpi.fc33.armv7hl/modules.builtin.alias.bin: remove failed: No such file or directory
echo "FIRMWAREDT=True" >/etc/u-boot.conf

%end
