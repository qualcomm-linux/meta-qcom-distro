SUMMARY = "Qualcomm virtualization packagegroup"
DESCRIPTION = "Package group to bring in packages required for virtualization"

inherit packagegroup

RDEPENDS:${PN} += " \
    libvirt \
    libvirt-libvirtd \
    libvirt-virsh \
    "

# qemu 11.0.0 only supports 64-bit hosts, and Linux dropped KVM host
# support for 32-bit Arm (v5.7), so kvmtool is only useful on aarch64
RDEPENDS:${PN}:append:aarch64 = " \
    kvmtool \
    qemu \
    swtpm \
    "
