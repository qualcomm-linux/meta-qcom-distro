# Provide the QUP firmware once /init starts, see initramfs-module-qupfw
QUPFW_SOC ?= "${SOC_FAMILY}"
QUPFW_SOC:qcs9100 = "sa8775p"
PACKAGE_INSTALL:append:qcom-distro = " initramfs-module-qupfw"
PACKAGE_INSTALL_ATTEMPTONLY:append:qcom-distro = " linux-firmware-qcom-${QUPFW_SOC}-qupv3fw"
ROOTFS_POSTPROCESS_COMMAND:append:qcom-distro = " initramfs_hide_qupfw"

initramfs_hide_qupfw() {
	cd ${IMAGE_ROOTFS}${nonarch_base_libdir}
	for f in $(find firmware -name 'qupv3fw.elf*' 2>/dev/null); do
		install -d $(dirname firmware-qup/${f#firmware/})
		mv $f firmware-qup/${f#firmware/}
	done
}
