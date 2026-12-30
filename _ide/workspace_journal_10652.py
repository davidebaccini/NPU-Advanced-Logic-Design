# 2026-12-29T15:39:01.851566
import vitis

client = vitis.create_client()
client.set_workspace(path="NPU-Advanced-Logic-Design")

platform = client.create_platform_component(name = "npu_8n_platform",hw_design = "$COMPONENT_LOCATION/../npu_4n/hw/npu_4n.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

