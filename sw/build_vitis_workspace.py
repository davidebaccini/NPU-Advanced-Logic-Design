import os
import shutil
import vitis

WORKSPACE = "C:/Users/david/NPU-Advanced-Logic-Design"
XSA_PATH = f"{WORKSPACE}/npu_4n/hw/npu_4n.xsa"
SW_DIR = f"{WORKSPACE}/sw"

PLAT_NAME = "npu_8n_platform"
APP0_NAME = "npu_cpu0"
APP1_NAME = "npu_cpu1"

COMMON_FILES = [
    "npu_4n.h",
    "npu_4n.c",
    "npu_dualcore_ipc.h",
    "npu_fsm.h",
    "npu_fsm.c",
]


def remove_existing_components(client, names):
    existing = {c["name"]: c["location"] for c in client.list_components()}
    for name in names:
        if name in existing:
            print(f"[INFO] Deleting existing component '{name}' ({existing[name]})")
            client.delete_component(name=existing[name])
    for name in names:
        comp_dir = os.path.join(WORKSPACE, name)
        if os.path.exists(comp_dir):
            print(f"[INFO] Removing stale directory '{comp_dir}'")
            shutil.rmtree(comp_dir)


def configure_cpu1_domain(domain1):
    proc_params = domain1.list_params(option="proc")
    flag_param = None
    for p in proc_params:
        if p["parameter_name"] == "proc_extra_compiler_flags":
            flag_param = p["parameter_name"]
            break
    if flag_param is None:
        for p in proc_params:
            if "compiler_flags" in p["parameter_name"]:
                flag_param = p["parameter_name"]
                break
    if flag_param is None:
        raise RuntimeError(
            f"Could not locate compiler flags parameter in {[p['parameter_name'] for p in proc_params]}"
        )

    cfg = domain1.get_config(option="proc", param=flag_param)
    cur_flags = cfg.get("value") or ""
    if "-DUSE_AMP=1" not in cur_flags:
        new_flags = f"{cur_flags} -DUSE_AMP=1".strip()
        domain1.set_config(option="proc", param=flag_param, value=new_flags)
    updated_flags = domain1.get_config(option="proc", param=flag_param).get("value")
    print(f"[INFO] CPU1 '{flag_param}' = '{updated_flags}'")

    os_param_names = {p["parameter_name"] for p in domain1.list_params(option="os")}
    for io_param in ("standalone_stdin", "standalone_stdout"):
        if io_param in os_param_names:
            domain1.set_config(option="os", param=io_param, value="none")
            print(f"[INFO] CPU1 '{io_param}' set to 'none'")


def configure_ddr_region(app_obj, base_addr, size):
    ld = app_obj.get_ld_script()
    regions = ld.get_memory_regions()
    ddr_names = [r["name"] for r in regions if "ddr" in r["name"].lower()]
    if not ddr_names:
        raise RuntimeError(f"No DDR memory region found in linker script: {regions}")
    ddr_name = ddr_names[0]
    print(f"[INFO] Updating linker region '{ddr_name}' -> base={base_addr}, size={size}")
    ld.update_memory_region(name=ddr_name, base_address=base_addr, size=size)


def main():
    if not os.path.isfile(XSA_PATH):
        raise FileNotFoundError(f"XSA not found at: {XSA_PATH}")

    client = vitis.create_client()
    try:
        client.set_workspace(path=WORKSPACE)

        # Clean up any previous components so rebuilds are deterministic
        remove_existing_components(client, [APP0_NAME, APP1_NAME, PLAT_NAME])

        print(f"[INFO] Creating platform '{PLAT_NAME}' from '{XSA_PATH}'...")
        platform = client.create_platform_component(
            name=PLAT_NAME,
            hw_design=XSA_PATH,
            os="standalone",
            cpu="ps7_cortexa9_0",
            domain_name="standalone_ps7_cortexa9_0",
            compiler="gcc",
        )

        print("[INFO] Adding Core 1 domain 'standalone_ps7_cortexa9_1'...")
        domain1 = platform.add_domain(
            cpu="ps7_cortexa9_1",
            os="standalone",
            name="standalone_ps7_cortexa9_1",
            display_name="standalone_ps7_cortexa9_1",
            compiler="gcc",
        )
        configure_cpu1_domain(domain1)

        print(f"[INFO] Building platform '{PLAT_NAME}'...")
        plat_status = platform.build()
        print(f"[INFO] Platform build status: {plat_status}")

        xpfm_path = f"{WORKSPACE}/{PLAT_NAME}/export/{PLAT_NAME}/{PLAT_NAME}.xpfm"
        if not os.path.isfile(xpfm_path):
            raise FileNotFoundError(f"Platform XPFM not found at: {xpfm_path}")

        print(f"[INFO] Creating application '{APP0_NAME}' on ps7_cortexa9_0...")
        app0 = client.create_app_component(
            name=APP0_NAME,
            platform=xpfm_path,
            domain="standalone_ps7_cortexa9_0",
            template="empty_application",
        )
        app0.import_files(from_loc=f"{SW_DIR}/common", files=COMMON_FILES, dest_dir_in_cmp="src")
        app0.import_files(from_loc=f"{SW_DIR}/cpu0", files=["main_cpu0.c"], dest_dir_in_cmp="src")
        configure_ddr_region(app0, base_addr="0x00100000", size="0x0FF00000")
        app0.generate_build_files()
        app0_status = app0.build()
        print(f"[INFO] {APP0_NAME} build status: {app0_status}")

        print(f"[INFO] Creating application '{APP1_NAME}' on ps7_cortexa9_1...")
        app1 = client.create_app_component(
            name=APP1_NAME,
            platform=xpfm_path,
            domain="standalone_ps7_cortexa9_1",
            template="empty_application",
        )
        app1.import_files(from_loc=f"{SW_DIR}/common", files=COMMON_FILES, dest_dir_in_cmp="src")
        app1.import_files(from_loc=f"{SW_DIR}/cpu1", files=["main_cpu1.c"], dest_dir_in_cmp="src")
        configure_ddr_region(app1, base_addr="0x10000000", size="0x0FF00000")
        app1.generate_build_files()
        app1_status = app1.build()
        print(f"[INFO] {APP1_NAME} build status: {app1_status}")

        print("[INFO] Vitis dual-core workspace build completed.")
    finally:
        vitis.dispose()


if __name__ == "__main__":
    main()
