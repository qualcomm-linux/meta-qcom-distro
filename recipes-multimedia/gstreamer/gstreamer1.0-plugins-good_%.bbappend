# gtk is an optional feature from the recipe and not enabled by default
# gtk plugins are needed for UI-based sample apps
PACKAGECONFIG:append:qcom-distro = " gtk"

# The pulse elements, including meta-qcom's pulsedirectsink, need the
# pulseaudio client library: libpulse, now that the pulseaudio recipe is gone.
PACKAGECONFIG:append:qcom-distro = " pulseaudio"
PACKAGECONFIG[pulseaudio] = "-Dpulse=enabled,-Dpulse=disabled,libpulse"
