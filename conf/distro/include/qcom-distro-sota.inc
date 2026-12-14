require conf/distro/sota.conf.inc

# Same root= as non-sota builds; PARTLABEL needs no findfs in the initramfs
OSTREE_KERNEL_ARGS_COMMON ?= "root=PARTLABEL=rootfs rootfstype=ext4"

INITRAMFS_IMAGE = "initramfs-ostree-image"

DISTRO_NAME:append = " (OTA-enabled)"

# ptest is not generally useful with ostree-based images (ro /usr)
DISTRO_FEATURES_OPTED_OUT += "ptest"

# Generate an OSTree repository tarball during image build
BUILD_OSTREE_REPO_TARBALL = "1"

# sota flashes ota-ext4, so the ext4 from the machine config is never read
IMAGE_FSTYPES:remove = "ext4"

# Allow fs-verity on the ota-ext4 root filesystem, as qcom-base.inc does for ext4
EXTRA_IMAGECMD:ota-ext4:append = " -O verity"
