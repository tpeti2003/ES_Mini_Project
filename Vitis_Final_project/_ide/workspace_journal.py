# 2026-12-17T19:44:36.395132375
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_Final_project")

platform = client.get_component(name="Final_Platform")
status = platform.build()

vitis.dispose()

