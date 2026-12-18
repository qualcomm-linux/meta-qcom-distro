FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PACKAGECONFIG:append:qcom-distro = " pstore"

SRC_URI:append:qcom-distro = " file://dmaheap-sysusers.conf"
SRC_URI:append:qcom-distro = " file://qcom-udev-trigger.conf"

do_install:append:qcom-distro() {
    install -d ${D}${libdir}/sysusers.d
    install -m 0644 ${UNPACKDIR}/dmaheap-sysusers.conf \
        ${D}${libdir}/sysusers.d/dmaheap.conf
    install -D -m 0644 ${UNPACKDIR}/qcom-udev-trigger.conf \
        ${D}${systemd_system_unitdir}/systemd-udev-trigger.service.d/qcom-udev-trigger.conf
}

FILES:${PN}:append:qcom-distro = " ${libdir}/sysusers.d/dmaheap.conf"
FILES:udev:append:qcom-distro = " \
    ${systemd_unitdir}/system/systemd-udev-trigger.service.d/qcom-udev-trigger.conf \
"
