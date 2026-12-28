# 2026-12-15T15:43:24.697602805
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis_HLS")

comp = client.create_hls_component(name = "cnn_shape",part = "xc7z020clg400-1",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

client.delete_component(name="cnn_shape")

client.delete_component(name="cnn_shape")

comp = client.create_hls_component(name = "cnn_hls",part = "xc7z020clg400-1",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_values(key="syn.file", values=["cnn_accel.cpp"])

cfg.set_values(key="syn.file", values=["cnn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file", values=["cnn_accel.cpp", "shape_accel.h", "/home/tpeti/V_ES_Mini_Project/cnn_weights.h"])

comp = client.create_hls_component(name = "snn_hls",part = "xc7z020clg400-1",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/snn_hls/hls_config.cfg")

cfg.set_values(key="syn.file", values=["snn_accel.cpp"])

cfg.set_values(key="syn.file", values=["snn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file", values=["snn_accel.cpp", "shape_accel.h", "/home/tpeti/V_ES_Mini_Project/snn_weights.h"])

comp = client.get_component(name="cnn_hls")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="shape_accel")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/snn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="shape_accel")

comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.csimflags", value="")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.cflags", value="")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_values(key="syn.file_cflags", values=[])

cfg.set_values(key="syn.file_csimflags", values=[])

cfg.set_values(key="syn.file", values=["cnn_accel.cpp", "shape_accel.h"])

cfg.set_value(section="hls", key="syn.csimflags", value="")

cfg.set_value(section="hls", key="syn.cflags", value="-I/home/tpeti/V_ES_Mini_Project")

cfg.set_values(key="syn.file_cflags", values=[])

cfg.set_values(key="syn.file", values=["cnn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file_csimflags", values=[])

cfg.set_values(key="syn.file_cflags", values=["cnn_accel.cpp,-I/home/tpeti/V_ES_Mini_Project"])

cfg.set_value(section="hls", key="syn.cflags", value="-I/home/tpeti/V_ES_Mini_Project")

cfg.set_value(section="hls", key="syn.csimflags", value="")

cfg.set_values(key="syn.file", values=["cnn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file_csimflags", values=[])

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/snn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.cflags", value="")

cfg.set_value(section="hls", key="syn.csimflags", value="")

cfg.set_values(key="syn.file_csimflags", values=[])

cfg.set_values(key="syn.file", values=["snn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file_cflags", values=[])

cfg.set_value(section="hls", key="syn.csimflags", value="")

cfg.set_value(section="hls", key="syn.cflags", value="")

cfg.set_values(key="syn.file", values=["snn_accel.cpp", "shape_accel.h"])

cfg.set_values(key="syn.file_cflags", values=["snn_accel.cpp,-I/home/tpeti/V_ES_Mini_Project"])

cfg.set_values(key="syn.file_csimflags", values=[])

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp = client.get_component(name="snn_hls")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/cnn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="package.output.file", value="cnn_shape_accel")

cfg.set_value(section="hls", key="package.ip.display_name", value="cnn_package")

cfg.set_value(section="hls", key="package.ip.name", value="cnn_shape")

comp = client.get_component(name="cnn_hls")
comp.run(operation="PACKAGE")

cfg = client.get_config_file(path="/home/tpeti/V_ES_Mini_Project/Vitis_HLS/snn_hls/hls_config.cfg")

cfg.set_value(section="hls", key="package.output.file", value="snn_shape_accel")

cfg.set_value(section="hls", key="package.ip.display_name", value="snn_package")

cfg.set_value(section="hls", key="package.ip.name", value="snn_shape")

comp = client.get_component(name="snn_hls")
comp.run(operation="PACKAGE")

vitis.dispose()

