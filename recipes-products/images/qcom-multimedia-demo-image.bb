require qcom-multimedia-image.bb

SUMMARY = "Feature rich Weston Wayland image with support for browser and other demos"

EXCLUDE_FROM_WORLD = "1"

CORE_IMAGE_BASE_INSTALL += " \
    ${@bb.utils.have_layer('chromium-browser-layer', d, 'chromium-ozone-wayland', '')} \
"
