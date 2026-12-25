#
# Copyright (C) The Infinity-X Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit proprietary files
$(call inherit-product, vendor/samsung/m33x/m33x-vendor.mk)

# Inherit common makefile
$(call inherit-product, device/samsung/s5e8825-common/common.mk)

# Inherit Dalvik VM configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-6144-dalvik-heap.mk)

DEVICE_PATH := device/samsung/m33x

# Audio - Configuration
PRODUCT_PACKAGES += mixer_paths.xml

$(call soong_config_set,samsungAudioVars,soundbooster_dsp_library,//vendor/samsung/m33x:lib_SoundBooster_ver1100)

# Init
PRODUCT_PACKAGES += \
    init.m33x.rc \
    init.m33x.unify.rc

# Installer
TARGET_ANDROID_INFO_EXTRA_FILE := device/samsung/m33x/configs/installer/android-info-extra.txt

# NFC - Configuration
PRODUCT_PACKAGES += \
    libnfc-nci.conf \
    libnfc-nxp.conf \
    libnfc-nxp_RF.conf

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
PRODUCT_PACKAGES += WiFiOverlayM33X

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)
