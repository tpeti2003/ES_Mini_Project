# 2026-12-10T11:14:37.984170982
import vitis

client = vitis.create_client()
client.set_workspace(path="PS_Vitis_UART")

comp = client.get_component(name="hello_world_assignment")
status = comp.clean()

platform = client.get_component(name="SPI_IMU")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../PL_IMU_record/PL_IMU_Record.xsa")

status = platform.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()

