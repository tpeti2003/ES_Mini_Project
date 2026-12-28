# 2026-12-17T19:45:16.964877987
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_HLS")

comp = client.get_component(name="cnn_hls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

