# Override DRPAI device tree patch for SolidRun RZ/V2N kernel fork
# The original patch (AI SDK v8.00) only enables drpai0 on the Renesas EVK.
# Replace it with a version that also enables it on rzv2n-sr-som.
#
# Also drop 0002-set-cru-amnaxiattr-axilen: it sets AMnAXIATTR.AXILEN to 0x6
# after our CRU patch has set it to 0xf, which would bring back the 4K RAW12
# per-line truncation.
FILESEXTRAPATHS:prepend:rzv2n-sr-som := "${THISDIR}/${PN}:"
SRC_URI:remove:rzv2n-sr-som = "file://0001-add-drpai-property-to-devicetree-RZV2N.patch"
SRC_URI:remove:rzv2n-sr-som = "file://0002-set-cru-amnaxiattr-axilen-RZV2N.patch"
SRC_URI:append:rzv2n-sr-som = " file://0001-add-drpai-property-to-devicetree-solidrun.patch"
