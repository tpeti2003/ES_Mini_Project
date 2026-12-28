# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/diskio.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/ff.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/ffconf.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/sleep.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/xilffs.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/xilffs_config.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/xilrsa.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/xiltimer.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/include/xtimer_config.h"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/lib/libxilffs.a"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/lib/libxilrsa.a"
  "/home/tpeti/V_ES_Mini_Project/Vitis_Final_project/Final_Platform/zynq_fsbl/zynq_fsbl_bsp/lib/libxiltimer.a"
  )
endif()
