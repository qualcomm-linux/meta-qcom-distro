DISTRO_NAME = "Qualcomm Linux Reference Distro"

DISTRO_VERSION = "2.99+snapshot-${METADATA_REVISION}"

# SDK variables.
SDK_VERSION = "${@d.getVar('DISTRO_VERSION').replace('snapshot-${METADATA_REVISION}', 'snapshot')}"
SDK_VERSION[vardepvalue] = "${SDK_VERSION}"
SDK_NAME = "${DISTRO}-${SDKMACHINE}-${IMAGE_BASENAME}-${TUNE_PKGARCH}-${MACHINE}"
SDK_VENDOR = "-qcomsdk"

TARGET_VENDOR = "-qcom"

# Ensure 'qcom-distro' appear at most once in DISTROOVERRIDES
DISTROOVERRIDES =. "${@ 'qcom-distro:' if d.getVar('DISTRO') != 'qcom-distro' else ''}"

DISTRO_FEATURES:append = " \
    efi \
    glvnd \
    minidebuginfo \
    opencl \
    overlayfs \
    pam \
    pni-names \
    polkit \
    security \
    virtualization \
    wifi \
    x11 \
"

# TPM 2.0 and KVM support: the tpm2 and kvm distro features
OE_FRAGMENTS += "meta-tpm/tpm2 meta-virtualization/kvm-host"

# Container configuration, with the "default" container profile
INHERIT += "meta-virt-cfg"

# Use systemd init manager for system initialization.
INIT_MANAGER = "systemd"

# Activate systemd watchdog
WATCHDOG_RUNTIME_SEC:pn-systemd = "30"

# Use rsyslog as default syslog utility
VIRTUAL-RUNTIME_base-utils-syslog = "rsyslog"

# Prepare a flat image directory structure suitable to flash with QDL
IMAGE_CLASSES += "image_types_qcom"
IMAGE_FSTYPES += "qcomflash"

# Allow fs-verity on the ext4 root filesystem
EXTRA_IMAGECMD:ext4:append = " -O verity"

# Set a default package class to avoid surprises
PACKAGE_CLASSES = "package_rpm"

# Avoid to duplicate the rootfs tarball by generating both tar.gz/tar.xz
IMAGE_FSTYPES:remove = "tar.gz"

# Extended SPDX / SBOM options
## Include kernel config by default in SBOM
SPDX_INCLUDE_KERNEL_CONFIG ?= "1"

# Pull in the initrd image by default
INITRAMFS_IMAGE = "initramfs-rootfs-image"
INITRAMFS_FSTYPES ?= "cpio.zst"

INHERIT += "buildhistory"
INHERIT += "image-buildinfo"
INHERIT += "recipe_sanity"

BUILDHISTORY_COMMIT = "1"

# Disable weston idle timeout
PACKAGECONFIG:append:pn-weston-init = " no-idle-timeout"
PACKAGECONFIG:append:pn-weston = " rdp headless"

PACKAGECONFIG:append:pn-qemu = " pixman virtfs vnc-jpeg vnc-sasl"

# Prefer TensorFlow Lite 2.16 due to availability of DSP‑certified AIHUB models
PREFERRED_VERSION_tensorflow-lite ??= "2.16.1"
PREFERRED_VERSION_flatbuffers-tflite ??= "23.5.26"
