# 2026-11-05T02:57:31.073148
import vitis

client = vitis.create_client()
client.set_workspace(path="ws")

platform = client.create_platform_component(name = "cora_plat",hw_design = "$COMPONENT_LOCATION/../../../fpga/project_main/project_main.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",generate_dtb = True)

platform = client.get_component(name="cora_plat")
status = platform.build()

comp = client.create_app_component(name="hello",platform = "$COMPONENT_LOCATION/../cora_plat/export/cora_plat/cora_plat.xpfm",domain = "standalone_ps7_cortexa9_0")

comp = client.get_component(name="hello")
status = comp.import_files(from_loc="$COMPONENT_LOCATION/../..", files=["main.c"], dest_dir_in_cmp = "src")

comp.build()

vitis.dispose()

