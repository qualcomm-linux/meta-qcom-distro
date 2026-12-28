FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PACKAGECONFIG:append:qcom-distro = " pstore"

SRC_URI:append:qcom-distro = " \
    file://dmaheap-sysusers.conf \
    file://mount-rate-limit.conf \
"

do_install:append:qcom-distro() {
    install -d ${D}${libdir}/sysusers.d
    install -m 0644 ${UNPACKDIR}/dmaheap-sysusers.conf \
        ${D}${libdir}/sysusers.d/dmaheap.conf
    install -d ${D}${systemd_unitdir}/system.conf.d
    install -m 0644 ${UNPACKDIR}/mount-rate-limit.conf \
        ${D}${systemd_unitdir}/system.conf.d/50-mount-rate-limit.conf
}

FILES:${PN}:append:qcom-distro = " \
    ${libdir}/sysusers.d/dmaheap.conf \
    ${systemd_unitdir}/system.conf.d/50-mount-rate-limit.conf \
"
