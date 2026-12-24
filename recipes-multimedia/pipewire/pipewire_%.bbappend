FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# OE-Core's pipewire leaves out the options that need recipes from
# meta-oe, which this layer has, so enable the ones meta-oe's recipe did.
PACKAGECONFIG:append:class-target:qcom-distro = " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'bluez-opus bluez-aptx', '', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'commercial', 'bluez-aac', '', d), '', d)} \
    jack libcamera libusb pulseaudio webrtc-echo-cancelling \
"
# The pulseaudio recipe is gone; libpulse is the client library it built.
PACKAGECONFIG[pulseaudio] = "-Dlibpulse=enabled,-Dlibpulse=disabled,libpulse,,${MLPREFIX}pipewire-pulse"

SRC_URI:append:qcom-distro = " file://dmaheap.conf"
SRC_URI:append:qcom-distro = " file://pipewire-telephony-dbus.conf"
SRC_URI:append:qcom-distro = " file://rlimits.conf"

do_install:append:qcom-distro() {
    install -d ${D}${systemd_system_unitdir}/pipewire.service.d
    install -m 0644 ${UNPACKDIR}/dmaheap.conf \
        ${D}${systemd_system_unitdir}/pipewire.service.d/dmaheap.conf
    install -m 0644 ${UNPACKDIR}/rlimits.conf \
        ${D}${systemd_system_unitdir}/pipewire.service.d/rlimits.conf
    install -d ${D}${systemd_system_unitdir}/pipewire-pulse.service.d
    install -m 0644 ${UNPACKDIR}/rlimits.conf \
        ${D}${systemd_system_unitdir}/pipewire-pulse.service.d/rlimits.conf
    install -Dm 0644 ${UNPACKDIR}/pipewire-telephony-dbus.conf \
        ${D}${sysconfdir}/dbus-1/system.d/pipewire-telephony-dbus.conf
}

FILES:${PN}:append:qcom-distro = " ${sysconfdir}/dbus-1/system.d/pipewire-telephony-dbus.conf"
CONFFILES:${PN}:append:qcom-distro = " ${sysconfdir}/dbus-1/system.d/pipewire-telephony-dbus.conf"

# Enable pipewire-pulse as a system-wide service
SYSTEMD_SERVICE:${PN}-pulse:qcom-distro = "pipewire-pulse.service"
SYSTEMD_AUTO_ENABLE:${PN}-pulse:qcom-distro = "enable"
SYSTEMD_PACKAGES:append:qcom-distro = " ${PN}-pulse"

FILES:${PN}-pulse:append:qcom-distro = " ${systemd_unitdir}/system-preset/98-pipewire-pulse.preset"
