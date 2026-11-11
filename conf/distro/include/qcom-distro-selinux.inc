DISTRO_FEATURES:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVE:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVESDK:append = " selinux"

DISTRO_EXTRA_RDEPENDS:append = " packagegroup-core-selinux"

DEFAULT_ENFORCING ?= "enforcing"

# swtpm's selinux PACKAGECONFIG builds its bundled SELinux policy
# modules and assumes /usr/share/selinux/devel/Makefile and host
# policy tools, which are not provided through the recipe sysroot.
# Keep the bundled policy disabled while swtpm policy is supplied by
# refpolicy-targeted.
#
# Upstream meta-security submission:
# https://lists.yoctoproject.org/g/yocto-patches/topic/122616719
PACKAGECONFIG:remove:pn-swtpm = "selinux"

IMAGE_CLASSES += "selinux-image"

DISTRO_NAME:append = " (SELinux-enabled)"
