# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# SPDX-License-Identifier: BSD-3-Clause-Clear

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# qcom-ptool uses YAML board/flavor layouts under platforms/. This patch
# gives qcs8300-ride-sx an eMMC flavor (upstream ships UFS only) and adds
# the three A/B OTA partitions (efi_b, rootfs_b, userdata) to both boards'
# eMMC layouts, on top of the upstream monaco-emmc / kodiak-emmc flavors.
# The generated gpt/rawprogram files land in partitions/<board>/emmc/,
# which QCOM_PARTITION_FILES_SUBDIR already points the qcomflash image at.
SRC_URI += "file://0001-abota-emmc-ab-partitions.patch"
