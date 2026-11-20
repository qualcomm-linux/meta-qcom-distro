FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:qcom-distro = " \
    file://0001-container-Label-run-cdi-as-container_runtime_t.patch \
    file://0002-docker-allow-dockerd-to-connect-to-pipewire.patch \
    file://0008-policy-modules-services-virt-add-swtpm-support.patch \
"

# Enable Docker-related SELinux booleans when the virtualization distro feature is enabled.
POLICY_BOOLEANS:append:qcom-distro = " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'virtualization', \
        'dockerd_connect_user_services=true \
         dockerd_mounton_xdg_downloads=true', '', d)} \
"
