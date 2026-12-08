FILESEXTRAPATHS:prepend:qcom-distro := "${THISDIR}/files:"

SRC_URI:append:qcom-distro = " \
    file://0001-zram-trigger-udev-after-initializing-swap.patch \
"

RDEPENDS:${PN}:append:qcom-distro = " ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'udev', '', d)}"

do_install:append:qcom-distro() {
    if ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'true', 'false', d)}; then
        sed -i -e "s,@BASE_BINDIR@,${base_bindir},g" \
            ${D}${systemd_unitdir}/system/zram-swap.service
    fi
}
