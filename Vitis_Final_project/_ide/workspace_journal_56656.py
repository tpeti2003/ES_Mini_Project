# 2026-12-15T16:48:50.250172761
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_Final_project")

platform = client.get_component(name="Final_Platform")
status = platform.build()

comp = client.get_component(name="Final_Application")
comp.build()

vitis.dispose()

