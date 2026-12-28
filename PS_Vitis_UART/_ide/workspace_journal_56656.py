# 2026-12-14T11:40:12.289609184
import vitis

client = vitis.create_client()
client.set_workspace(path="PS_Vitis_UART")

comp = client.get_component(name="hello_world_assignment")
status = comp.clean()

platform = client.get_component(name="SPI_IMU")
status = platform.build()

status = platform.build()

comp.build()

status = client.export_projects(components = ["hello_world_assignment", "SPI_IMU"], system_projects = [], include_build_dir = False, dest = "/home/tpeti/V_ES_Mini_Project/Vitis_for_nxt_stp.zip")

vitis.dispose()

