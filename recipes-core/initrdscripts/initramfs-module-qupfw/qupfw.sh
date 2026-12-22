#!/bin/sh
# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# SPDX-License-Identifier: MIT

# initramfs-framework module, installed as /init.d/00-qupfw so it runs
# before the other modules.
#
# qupv3fw.elf is shipped in firmware-qup, where the kernel does not look,
# so the QUP serial engines defer during kernel init instead of delaying
# /init. Move it in place and probe the deferred engines again.

QUPFW_DIR="@FWDIR@-qup"
QUPFW_DEVICES="@DEVICES@"

qupfw_enabled() {
	[ -d "$QUPFW_DIR" ]
}

qupfw_run() {
	if [ -e "@FWDIR@" ]; then
		cp -a "$QUPFW_DIR/." "@FWDIR@/" && rm -rf "$QUPFW_DIR"
	else
		mv "$QUPFW_DIR" "@FWDIR@"
	fi

	[ -r "$QUPFW_DEVICES" ] || return 0
	# Each line is "<bus> <pattern>", e.g. "platform *.geniqup/*"
	while read -r bus pattern; do
		case "$bus" in
			""|"#"*) continue ;;
		esac
		for path in /sys/bus/$bus/devices/$pattern; do
			dev="${path##*/}"
			[ -e "/sys/bus/$bus/devices/$dev" ] || continue
			[ -e "/sys/bus/$bus/devices/$dev/driver" ] && continue
			echo "$dev" > "/sys/bus/$bus/drivers_probe" 2>/dev/null ||
				debug "qupfw: probing $bus device $dev failed"
		done
	done < "$QUPFW_DEVICES"
}
