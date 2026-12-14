# libtpms always builds with -Werror and gcc reports false positives at -Og.
# Drop once fixed upstream.
DEBUG_OPTIMIZATION:append:qcom-distro = " -Wno-error=maybe-uninitialized"
