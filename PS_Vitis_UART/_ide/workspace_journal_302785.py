# 2026-12-14T11:13:19.736806318
import vitis

client = vitis.create_client()
client.set_workspace(path="PS_Vitis_UART")

comp = client.get_component(name="hello_world_assignment")
status = comp.clean()

platform = client.get_component(name="SPI_IMU")
status = platform.build()

comp.build()

vitis.dispose()

