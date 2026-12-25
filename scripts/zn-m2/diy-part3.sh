#!/bin/bash
# OpenWrt DIY script part 3 (after feeds install)

# Modify version banner
sed -i "s/DISTRIB_DESCRIPTION='*.*'/DISTRIB_DESCRIPTION='OpenWrt IPQ6000 ZN-M2 EasyTier+Passwall (build time: $(date +%Y%m%d))'/g" package/base-files/files/etc/openwrt_release

# Use the newer Go toolchain required by recent Passwall/Xray/Sing-Box packages
rm -rf feeds/packages/lang/golang
git clone https://github.com/sbwml/packages_lang_golang -b 27.x feeds/packages/lang/golang
