# 2026-12-15T16:41:38.935838104
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_Final_project")

platform = client.get_component(name="Final_Platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../Vivado_PL_DFX/project_1/PL_DFX_Final.xsa")

status = platform.build()

comp = client.get_component(name="Final_Application")
status = comp.clean()

vitis.dispose()

