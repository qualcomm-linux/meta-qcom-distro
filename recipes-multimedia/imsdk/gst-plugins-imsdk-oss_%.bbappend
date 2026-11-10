FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:qcom-distro = " file://weston-qdemo-launcher.ini"

do_install:append:qcom-distro() {
    install -d ${D}${datadir}/qdemo
    install -m 0644 ${UNPACKDIR}/weston-qdemo-launcher.ini ${D}${datadir}/qdemo/
}

FILES:${PN}-apps:append:qcom-distro = " ${datadir}/qdemo/weston-qdemo-launcher.ini"

# The launcher entry is appended to weston.ini, which weston-init installs:
# make sure weston-init is installed first.
RDEPENDS:${PN}-apps:append:qcom-distro = " weston-init"

pkg_postinst:${PN}-apps:qcom-distro() {
    weston_config="$D${sysconfdir}/xdg/weston/weston.ini"
    [ -f "$weston_config" ] || exit 1

    # Add the entry only once, also when the package is installed again
    if ! grep -Fqx "path=${bindir}/Qdemo" "$weston_config"; then
        cat "$D${datadir}/qdemo/weston-qdemo-launcher.ini" >> "$weston_config"
    fi
}

pkg_prerm:${PN}-apps:qcom-distro() {
    weston_config="${sysconfdir}/xdg/weston/weston.ini"

    # Remove the launcher block that pkg_postinst added, with its empty line
    if [ -f "$weston_config" ]; then
        sed -i ':a;N;$!ba;s#\n\n\[launcher\]\nicon=${datadir}/qdemo/Qdemo\.png\npath=${bindir}/Qdemo\(\n\|$\)#\1#' "$weston_config"
    fi
}
