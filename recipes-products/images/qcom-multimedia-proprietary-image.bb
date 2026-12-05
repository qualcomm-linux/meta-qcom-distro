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

CORE_IMAGE_BASE_INSTALL:append = " \
    ${@bb.utils.contains('BBFILE_COLLECTIONS', 'meta-audioreach', ' packagegroup-audioreach', '', d)} \
"

TOOLCHAIN_HOST_TASK:append = " nativesdk-protobuf-compiler"
TOOLCHAIN_HOST_TASK:append = " nativesdk-gobject-introspection-tools nativesdk-gobject-introspection-dev nativesdk-protobuf-compiler"
TOOLCHAIN_TARGET_TASK:append = " gobject-introspection-tools"
