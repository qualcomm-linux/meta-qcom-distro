FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:qcom-distro = " \
    file://0001-Allow-network-manager-to-use-bpf-for-IPv4-collision-.patch \
"

# Enable Docker-related SELinux booleans when the virtualization distro feature is enabled.
POLICY_BOOLEANS:append:qcom-distro = " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'virtualization', \
        'dockerd_connect_user_services=true \
         dockerd_mounton_xdg_downloads=true', '', d)} \
"
