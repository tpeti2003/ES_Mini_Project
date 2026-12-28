# 2026-12-09T15:45:29.960435191
import vitis

client = vitis.create_client()
client.set_workspace(path="PS_Vitis_UART")

status = client.import_projects(src = "/home/tpeti/V_ES_Mini_Project/Ass1_Vitis.zip", components = ["hello_world_assignment", "SPI_IMU"], system_projects = [],  dest = "/home/tpeti/V_ES_Mini_Project/PS_Vitis_UART")

platform = client.get_component(name="SPI_IMU")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../PL_IMU_record/PL_Record_Shape.xsa")

status = platform.build()

status = platform.build()

comp = client.get_component(name="hello_world_assignment")
comp.build()

status = comp.update_platform(platform="$COMPONENT_LOCATION/../SPI_IMU/export/SPI_IMU/SPI_IMU.xpfm")

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

comp.set_app_config(key = "USER_COMPILE_SOURCES", values = ["/home/tpeti/V_ES_Mini_Project/PS_Vitis_UART/hello_world_assignment/src/main.c", "platform.c"])

status = platform.build()

comp.build()

vitis.dispose()

