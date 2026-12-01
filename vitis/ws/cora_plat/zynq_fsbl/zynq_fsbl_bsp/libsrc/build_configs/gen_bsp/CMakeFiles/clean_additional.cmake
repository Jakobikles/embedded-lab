# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/diskio.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/ff.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/ffconf.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/sleep.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/xilffs.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/xilffs_config.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/xilrsa.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/xiltimer.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/include/xtimer_config.h"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/lib/libxilffs.a"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/lib/libxilrsa.a"
  "/local/wileyj6/CSCI497I_Base_Cora/vitis/ws/cora_plat/zynq_fsbl/zynq_fsbl_bsp/lib/libxiltimer.a"
  )
endif()
