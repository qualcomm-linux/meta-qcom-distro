FILESEXTRAPATHS:prepend:qcom-distro := "${THISDIR}/files:"

SRC_URI:append:qcom-distro = " \
    file://0001-zram-trigger-udev-after-initializing-swap.patch \
    file://0002-zram-activate-swap-from-zram-swap.service.patch \
"

do_install:append:qcom-distro() {
    if ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'true', 'false', d)}; then
        sed -i -e "s,@BASE_SBINDIR@,${base_sbindir},g" \
            ${D}${systemd_unitdir}/system/zram-swap.service
        rm -f ${D}${systemd_unitdir}/system/dev-zram0.swap
    fi
}

SYSTEMD_SERVICE:${PN}:qcom-distro = "zram-swap.service"
