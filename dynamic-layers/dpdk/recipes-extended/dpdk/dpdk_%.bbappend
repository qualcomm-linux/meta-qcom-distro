PACKAGECONFIG:append:qcom-distro = " shared afxdp"

FILESEXTRAPATHS:prepend := "${THISDIR}:"

SRC_URI:append:qcom-distro = " \
    file://0001-dpdk-initial-patch-for-stmmac-support.patch \
"

