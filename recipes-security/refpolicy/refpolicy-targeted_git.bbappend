FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:qcom-distro = " \
    file://0001-Allow-network-manager-to-use-bpf-for-IPv4-collision-.patch \
    file://0002-wayland-Add-wayland_stream_connect-interface.patch \
    file://0003-wayland-Label-sockets-under-run-with-wayland_runtime.patch \
    file://0004-docker-Add-tunable-gated-optional-policy-for-dockerd.patch \
    file://0005-xdg-Add-interface-for-mounting-on-Downloads-director.patch \
    file://0006-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch \
    file://0007-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch \
    file://0008-container-Label-run-cdi-as-container_runtime_t.patch \
    file://0009-docker-allow-dockerd-to-connect-to-pipewire.patch \
    file://0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch \
    file://0008-policy-modules-services-virt-add-swtpm-support.patch \
    file://0009-policy-modules-services-virt-mount-namespace-cleanup.patch \
    file://0011-wireplumber-add-SELinux-policy-module.patch \
"

# Enable Docker-related SELinux booleans when the virtualization distro feature is enabled.
POLICY_BOOLEANS:append:qcom-distro = " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'virtualization', \
        'dockerd_connect_user_services=true \
         dockerd_mounton_xdg_downloads=true', '', d)} \
"
