# Renesas fixes for the AI SDK v8.00 DRP-AI driver.
# The shared memory fix must match the one in kernel-module-drp: both drivers
# use the same reset line and shared memory.
FILESEXTRAPATHS:prepend:rzv2n-sr-som := "${THISDIR}/${PN}:"
SRC_URI:append:rzv2n-sr-som = " \
    file://0001-drpai-fix-s2idle.patch \
    file://0002-drpai-fix-shared-memory-init.patch \
"
