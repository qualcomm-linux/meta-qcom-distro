DISTRO_FEATURES:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVE:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVESDK:append = " selinux"

DISTRO_EXTRA_RDEPENDS:append = " packagegroup-core-selinux"

DEFAULT_ENFORCING ?= "enforcing"

PREFERRED_PROVIDER_virtual/refpolicy ?= "refpolicy-targeted"

# Use refpolicy instead of swtpm's bundled SELinux policy.
#
# Upstream meta-security submission:
# https://lists.yoctoproject.org/g/yocto-patches/topic/122616719
PACKAGECONFIG:remove:pn-swtpm = "selinux"

IMAGE_CLASSES += "selinux-image"

DISTRO_NAME:append = " (SELinux-enabled)"
