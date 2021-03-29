repo --name=fedora --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=fedora-$releasever&arch=$basearch
repo --name=updates --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=updates-released-f$releasever&arch=$basearch
#repo --name=updates-testing --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=updates-testing-f$releasever&arch=$basearch
url --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=fedora-$releasever&arch=$basearch

repo --name=kernel-rpi --baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/kernel-rpi/fedora-$releasever-$basearch/ --priority=50
repo --name=bcm283x-firmware-rpi --baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm283x-firmware-rpi/fedora-$releasever-$basearch/ --priority=50
repo --name=bcm434xx-firmware-rpi --baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/bcm434xx-firmware-rpi/fedora-$releasever-$basearch/ --priority=50

repo --name=pykickstart --baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/pykickstart/fedora-$releasever-$basearch/ --priority=50
repo --name=livecd-tools --baseurl=https://download.copr.fedorainfracloud.org/results/dwrobel/livecd-tools/fedora-$releasever-$basearch/ --priority=50
