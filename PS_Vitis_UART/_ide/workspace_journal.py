# 2026-12-17T19:41:10.530409423
import vitis

client = vitis.create_client()
client.set_workspace(path="PS_Vitis_UART")

vitis.dispose()

