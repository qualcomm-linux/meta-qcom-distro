SUMMARY = "initramfs-framework module providing the QUP firmware once /init starts"
DESCRIPTION = "Moves qupv3fw.elf from ${nonarch_base_libdir}/firmware-qup \
into ${nonarch_base_libdir}/firmware when /init starts and probes the QUP \
serial engines again, so their probes do not delay running /init."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
RDEPENDS:${PN} = "initramfs-framework-base ${VIRTUAL-RUNTIME_base-utils}"

SRC_URI = "file://qupfw.sh"

S = "${UNPACKDIR}"

inherit allarch

# Devices to probe again, as <bus>:<pattern> under /sys/bus/<bus>/devices/
QUPFW_DEVICES ?= "platform:*.geniqup/*"

do_install() {
    install -d ${D}/init.d ${D}${sysconfdir}
    sed -e 's|@FWDIR@|${nonarch_base_libdir}/firmware|g' \
        -e 's|@DEVICES@|${sysconfdir}/initramfs-qupfw.devices|g' \
        ${S}/qupfw.sh > ${D}/init.d/00-qupfw
    chmod 0755 ${D}/init.d/00-qupfw
    : > ${D}${sysconfdir}/initramfs-qupfw.devices
    for d in ${QUPFW_DEVICES}; do
        echo "${d%%:*} ${d#*:}" >> ${D}${sysconfdir}/initramfs-qupfw.devices
    done
}

FILES:${PN} = "/init.d/ ${sysconfdir}/initramfs-qupfw.devices"
