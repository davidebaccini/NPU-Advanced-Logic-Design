# 2026-11-11T10:23:37.725528800
import vitis

client = vitis.create_client()
client.set_workspace(path="NPU-Advanced-Logic-Design")

platform = client.create_platform_component(
    name="npu_4n",
    hw_design="npu_4n/hw/npu_4n.xsa",
    os="standalone",
    cpu="ps7_cortexa9_0",
    domain_name="standalone_ps7_cortexa9_0",
    compiler="gcc"
)

vitis.dispose()
