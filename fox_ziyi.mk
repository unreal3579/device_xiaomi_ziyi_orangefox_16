#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2024-2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#

# screen settings
OF_SCREEN_H := 2400
OF_STATUS_H := 99
OF_HIDE_NOTCH := 1
OF_STATUS_INDENT_LEFT := 56
OF_STATUS_INDENT_RIGHT := 48
OF_ALLOW_DISABLE_NAVBAR := 0
OF_USE_GREEN_LED := 0
OF_CLOCK_POS := 1

# other stuff
OF_QUICK_BACKUP_LIST := /boot;/data;
OF_ENABLE_LPTOOLS := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1

# number of list options before scrollbar creation
OF_OPTIONS_LIST_NUM := 9

# A/B with recovery partition
OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1

# ----- data format stuff -----
# ensure that /sdcard is bind-unmounted before f2fs data repair or format
OF_UNBIND_SDCARD_F2FS := 1

# automatically wipe /metadata after data format
OF_WIPE_METADATA_AFTER_DATAFORMAT := 1

# avoid MTP issues after data format
# OF_BIND_MOUNT_SDCARD_ON_FORMAT := 1

# don't spam the console with loop errors
OF_LOOP_DEVICE_ERRORS_TO_LOG := 1

# lz4 compression
OF_USE_LZ4_COMPRESSION := 1 

# build all the partition tools
OF_ENABLE_ALL_PARTITION_TOOLS := 1

# enable the FRP addon
OF_ENABLE_FRP_ADDON := 1

# dmctl
OF_USE_DMCTL := 1

# require rebooting recovery after flashing a ROM
OF_BLOCK_OPERATIONS_AFTER_ROM_FLASH := 1

# force unmount sdcards before rebooting
OF_UNMOUNT_SDCARDS_BEFORE_REBOOT := 1

# wlan
OF_ENABLE_WLAN := 1

# gentler vibrations defaults
OF_VIBRATION_DEFAULTS := 20,20,160

# don't reboot automatically after openrecoveryscript operations
OF_DISABLE_ORS_AUTO_REBOOT := 1

# wlan (override the common repo if needed)
ifneq ($(FOX_WLAN_BUILD),1)
   OF_ENABLE_WLAN :=
   OF_WLAN_AP :=
endif
#
OF_MAINTAINER := unreal3579
FOX_VARIANT := ziyi
