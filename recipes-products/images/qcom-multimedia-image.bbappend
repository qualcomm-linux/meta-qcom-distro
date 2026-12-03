# In bbappend, so it doesn't affect other images which are based on
# qcom-multimedia-image

# Prevent closed-source packages from being installed into the image
BAD_RECOMMENDATIONS += " \
    libfastcvdsp-stub1 \
    libfastcvopt1 \
    libvulkan-adreno1 \
    qairt-sdk-hexagon-v66 \
    qairt-sdk-hexagon-v68 \
    qairt-sdk-hexagon-v73 \
    qairt-sdk-hexagon-v75 \
"

# Error out if any of the closed source packages get pulled into the image
INCOMPATIBLE_LICENSE = " \
    LICENSE.qcom \
    LICENSE.qcom-2 \
    qcom-ai-stack \
"

# Allow closed source firmware packages
INCOMPATIBLE_LICENSE_EXCEPTIONS = "\
    camxfirmware-hamoa:LICENSE.qcom-2 \
    camxfirmware-kodiak:LICENSE.qcom-2 \
    camxfirmware-lemans:LICENSE.qcom-2 \
    camxfirmware-monaco:LICENSE.qcom-2 \
    camxfirmware-nord:LICENSE.qcom-2 \
    camxfirmware-purwa:LICENSE.qcom-2 \
    camxfirmware-talos:LICENSE.qcom-2 \
    firmware-qcom-boot-eliza:LICENSE.qcom-2 \
    firmware-qcom-boot-glymur:LICENSE.qcom-2 \
    firmware-qcom-boot-hawi:LICENSE.qcom-2 \
    firmware-qcom-boot-iq-x7181:LICENSE.qcom-2 \
    firmware-qcom-boot-kaanapali:LICENSE.qcom-2 \
    firmware-qcom-boot-maili:LICENSE.qcom-2 \
    firmware-qcom-boot-nord:LICENSE.qcom-2 \
    firmware-qcom-boot-qcs615:LICENSE.qcom-2 \
    firmware-qcom-boot-qcs6490:LICENSE.qcom-2 \
    firmware-qcom-boot-qcs8300:LICENSE.qcom-2 \
    firmware-qcom-boot-qcs9100:LICENSE.qcom-2 \
    firmware-qcom-boot-qrb2210:LICENSE.qcom-2 \
    firmware-qcom-boot-qrb2210-rb1:LICENSE.qcom \
    firmware-qcom-boot-shikra:LICENSE.qcom-2 \
    firmware-qcom-boot-sm8750:LICENSE.qcom-2 \
    qtee-tas-glymur:LICENSE.qcom-2 \
    qtee-tas-hamoa:LICENSE.qcom-2 \
    qtee-tas-kaanapali:LICENSE.qcom-2 \
    qtee-tas-mahua:LICENSE.qcom-2 \
    qtee-tas-nord:LICENSE.qcom-2 \
    qtee-tas-purwa:LICENSE.qcom-2 \
    qtee-tas-qcm2290:LICENSE.qcom-2 \
    qtee-tas-qcm6490:LICENSE.qcom-2 \
    qtee-tas-qcs615:LICENSE.qcom-2 \
    qtee-tas-qcs8300:LICENSE.qcom-2 \
    qtee-tas-qcs9100:LICENSE.qcom-2 \
    qtee-tas-shikra:LICENSE.qcom-2 \
    qtee-tas-sm8750:LICENSE.qcom-2 \
    trusted-firmware-a-qcom:LICENSE.qcom \
    trusted-firmware-a-qcom-rb3gen2:LICENSE.qcom \
"

# QA check considers packages in INCOMPATIBLE_LICENSE_EXCEPTIONS list still to
# be an error. Disable the check as we need to include boot firmware into the
# image.
ERROR_QA:remove = "license-exception"
