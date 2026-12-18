require qcom-multimedia-image.bb

SUMMARY = "An image built on top of multimedia image for proprietary features"

# This image is compatible only with aarch64 (ARMv8)
COMPATIBLE_MACHINE = "^$"
COMPATIBLE_MACHINE:aarch64 = "(.*)"

CORE_IMAGE_BASE_INSTALL += " \
    camera-service \
    camx-dlkm \
    camx-hamoa \
    camx-kodiak \
    camx-lemans \
    camx-nhx \
    camx-nord \
    camx-shikra \
    camx-talos \
    gst-plugins-imsdk-prop \
    iris-video-dlkm \
    kgsl-dlkm \
    libdiag-bin \
    location-apis \
    location-apis-testapp \
    onnxruntime-qnn \
    qcom-adreno \
    qcom-sensors-binaries \
    quickboot-camera-camx \
    quickboot-camera-preview-camx \
    quickboot-camera-readiness-camx \
"

# qwes is only built for the SoCs it ships trusted applications for.
CORE_IMAGE_BASE_INSTALL:append:qcm6490 = " qwes"
CORE_IMAGE_BASE_INSTALL:append:qcs615 = " qwes"
CORE_IMAGE_BASE_INSTALL:append:qcs8300 = " qwes"
CORE_IMAGE_BASE_INSTALL:append:qcs9100 = " qwes"

CORE_IMAGE_BASE_INSTALL:append = " \
    ${@bb.utils.contains('BBFILE_COLLECTIONS', 'meta-audioreach', ' packagegroup-audioreach', '', d)} \
"

TOOLCHAIN_HOST_TASK:append = " nativesdk-protobuf-compiler"
