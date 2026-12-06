require qcom-multimedia-proprietary-image.bb

SUMMARY += "(with container orchestration)"

REQUIRED_DISTRO_FEATURES += "virtualization"

CORE_IMAGE_BASE_INSTALL += " \
    cfs-snapshotter \
    kubeadm \
    kubernetes \
    kubernetes-misc \
    ocicfs \
    packagegroup-containerd \
    packagegroup-oci \
"
