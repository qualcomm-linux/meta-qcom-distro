DISTRO_FEATURES:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVE:append = " selinux"
DISTRO_FEATURES_FILTER_NATIVESDK:append = " selinux"

DISTRO_EXTRA_RDEPENDS:append = " packagegroup-core-selinux"

DEFAULT_ENFORCING ?= "enforcing"

# swtpm's selinux PACKAGECONFIG fails in qcom-distro-selinux
# builds because upstream configure checks the build host for
# /usr/share/selinux/devel/Makefile and semodule, resulting in:
# "Is selinux-policy-devel installed?" during do_configure.
# Keep SELinux policy generation disabled as a temporary QLI
# workaround until swtpm supports this in the Yocto build environment.
PACKAGECONFIG:remove:pn-swtpm = "selinux"

IMAGE_CLASSES += "selinux-image"

DISTRO_NAME:append = " (SELinux-enabled)"
