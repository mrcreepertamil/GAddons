@tool
extends RefCounted


func get_toolchain_error() -> String:
    if not OS.has_environment("DEVKITPRO"):
        return "DEVKITPRO is not set. Install devkitPro/devkitARM and configure its environment before exporting."

    var devkitpro := OS.get_environment("DEVKITPRO")
    var devkitarm := OS.get_environment("DEVKITARM")
    if devkitarm.is_empty():
        devkitarm = devkitpro.path_join("devkitARM")

    var rules_path := devkitarm.path_join("gba_rules")
    if not FileAccess.file_exists(rules_path):
        return "Could not find devkitARM gba_rules at: " + rules_path

    var make_output: Array = []
    var make_exit := OS.execute("make", ["--version"], make_output, true)
    if make_exit != 0:
        return "GNU Make could not be started. Install it and ensure the 'make' command is available on PATH."

    return ""


func build(template_dir: String) -> Dictionary:
    var toolchain_error := get_toolchain_error()
    if not toolchain_error.is_empty():
        return {
            "ok": false,
            "message": toolchain_error
        }

    if not DirAccess.dir_exists_absolute(template_dir):
        return {
            "ok": false,
            "message": "GBA template folder was not found: " + template_dir
        }

    var output: Array = []
    var exit_code := OS.execute("make", ["-C", template_dir], output, true)
    var log := ""
    for line in output:
        log += str(line) + "\n"

    return {
        "ok": exit_code == 0,
        "exit_code": exit_code,
        "message": log,
        "rom_path": template_dir.path_join("gba_smoke_test.gba")
    }
