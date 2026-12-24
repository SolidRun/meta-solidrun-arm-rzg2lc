# Renesas fixes for the AI SDK v8.00 DRP driver.
# meta-rz-codecs and meta-rz-opencva ship identical copies of this recipe, so
# this bbappend is shared and enabled when either layer is present.
FILESEXTRAPATHS:prepend:rzv2n-sr-som := "${THISDIR}/${PN}:"
SRC_URI:append:rzv2n-sr-som = " \
    file://0001-drp-fix-s2idle.patch \
    file://0002-drp-fix-shared-memory-init.patch \
"
