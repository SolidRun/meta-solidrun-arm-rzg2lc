# Skip the AI SDK GPV/DRP bus and LPDDR4 tuning patch: the SolidRun ATF fork
# already contains these changes, so the patch does not apply.
SRC_URI:remove:rzv2n-sr-som = "file://0000-ddr_param_def_lpddr4-rzv2n_1.patch"
