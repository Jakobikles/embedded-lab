# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/include/sleep.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/include/xiltimer.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/include/xtimer_config.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/lib/libxiltimer.a"
  )
endif()
