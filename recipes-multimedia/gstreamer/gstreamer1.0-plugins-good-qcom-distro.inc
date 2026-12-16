# The pulse elements, including meta-qcom's pulsedirectsink, need the
# pulseaudio client library: libpulse, now that the pulseaudio recipe is gone.
PACKAGECONFIG:append = " pulseaudio"
PACKAGECONFIG[pulseaudio] = "-Dpulse=enabled,-Dpulse=disabled,libpulse"
