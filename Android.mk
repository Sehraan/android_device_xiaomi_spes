# Copyright (C) 2023 Paranoid Android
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

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),spes)

include $(call all-makefiles-under,$(LOCAL_PATH))

# The common QTI makefile only walks one level under vendor/.
TARGET_MEDIA_COMPONENT_VARIANT := media-legacy
include device/qcom/common/vendor/media/legacy/Android.mk
LOCAL_PATH := device/xiaomi/spes

# Use Make for the two stock overrides. Soong emits duplicate symbols
# rules for identically named executables even with package overrides.
include $(CLEAR_VARS)
LOCAL_MODULE := hvdcp_opti_spes
LOCAL_MODULE_STEM := hvdcp_opti
LOCAL_OVERRIDES_MODULES := hvdcp_opti
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_VENDOR_MODULE := true
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/xiaomi/spes/proprietary/vendor/bin/hvdcp_opti
LOCAL_SHARED_LIBRARIES := libcutils libutils liblog libc++ libc libm libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := cnss-daemon_spes
LOCAL_MODULE_STEM := cnss-daemon
LOCAL_OVERRIDES_MODULES := cnss-daemon
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_VENDOR_MODULE := true
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/xiaomi/spes/proprietary/vendor/bin/cnss-daemon
LOCAL_SHARED_LIBRARIES := libcutils liblog libqmi_cci libqmi_common_so libnl libcld80211 libperipheral_client libmdmdetect libqmiservices libc++ libc libm libdl
include $(BUILD_PREBUILT)

endif
