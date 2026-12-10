BBCLASSEXTEND:append = " nativesdk"

DEPENDS:append:class-nativesdk = " glib-2.0"
EXTRA_OEMESON:append:class-nativesdk = " -Dbuild_introspection_data=false"

do_configure:prepend:class-nativesdk() {
    # Same shebang fix as class-native: replace absolute python path with env lookup
    # so the installed scripts work in the relocatable SDK environment.
    sed -i -e '1s,#!.*,#!${USRBINPATH}/env python3,' ${S}/tools/g-ir-tool-template.in
}

# Install cross-compilation wrapper scripts into the nativesdk sysroot.
# These are needed by g-ir-scanner when cross-compiling GIR data from an SDK
# (without a full Yocto build environment). The wrappers route ldd through
# objdump and binary execution through qemu-aarch64.
do_install:append:class-nativesdk() {
    install -d ${D}${bindir}

    cat > ${D}${bindir}/g-ir-scanner-lddwrapper << 'EOF'
#!/bin/sh
${OECORE_NATIVE_SYSROOT}/usr/bin/aarch64-qcom-linux/aarch64-qcom-linux-objdump -p "$@"
EOF

    cat > ${D}${bindir}/g-ir-scanner-qemuwrapper << 'EOF'
#!/bin/sh
export GIO_MODULE_DIR=${SDKTARGETSYSROOT}/usr/lib/gio/modules-dummy
export LD_LIBRARY_PATH="${GIR_EXTRA_LIBS_PATH}:${SDKTARGETSYSROOT}/usr/lib:${SDKTARGETSYSROOT}/lib"
${OECORE_NATIVE_SYSROOT}/usr/bin/qemu-aarch64 -L ${SDKTARGETSYSROOT} "$@"
EOF

    cat > ${D}${bindir}/g-ir-scanner-wrapper << 'EOF'
#!/bin/sh
export GI_SCANNER_DISABLE_CACHE=1
NATIVE_SYSROOT=${OECORE_NATIVE_SYSROOT}
TARGET_SYSROOT=${SDKTARGETSYSROOT}
g-ir-scanner \
    --lib-dirs-envvar=GIR_EXTRA_LIBS_PATH \
    --use-binary-wrapper=${NATIVE_SYSROOT}/usr/bin/g-ir-scanner-qemuwrapper \
    --use-ldd-wrapper=${NATIVE_SYSROOT}/usr/bin/g-ir-scanner-lddwrapper \
    --add-include-path=${TARGET_SYSROOT}/usr/share/gir-1.0 \
    --add-include-path=${TARGET_SYSROOT}/usr/lib/gir-1.0 \
    "$@"
EOF

    cat > ${D}${bindir}/g-ir-compiler-wrapper << 'EOF'
#!/bin/sh
${OECORE_NATIVE_SYSROOT}/usr/bin/g-ir-scanner-qemuwrapper \
    ${SDKTARGETSYSROOT}/usr/bin/g-ir-compiler "$@"
EOF

    chmod +x ${D}${bindir}/g-ir-scanner-lddwrapper \
              ${D}${bindir}/g-ir-scanner-qemuwrapper \
              ${D}${bindir}/g-ir-scanner-wrapper \
              ${D}${bindir}/g-ir-compiler-wrapper
}

FILES:${PN}-tools:append:class-nativesdk = " \
    ${bindir}/g-ir-scanner-lddwrapper \
    ${bindir}/g-ir-scanner-qemuwrapper \
    ${bindir}/g-ir-scanner-wrapper \
    ${bindir}/g-ir-compiler-wrapper \
"
