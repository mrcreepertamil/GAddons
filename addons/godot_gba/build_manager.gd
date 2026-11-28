@tool
extends RefCounted


func build(template_dir: String) -> Dictionary:
    if not OS.has_environment("DEVKITPRO"):
        return {
            "ok": false,
            "message": "DEVKITPRO is not set. Install devkitPro/devkitARM and configure its environment first."
        }

    var devkitpro := OS.get_environment("DEVKITPRO")
    var devkitarm := OS.get_environment("DEVKITARM")
    if devkitarm.is_empty():
        devkitarm = devkitpro.path_join("devkitARM")

    var rules_path := devkitarm.path_join("gba_rules")
    if not FileAccess.file_exists(rules_path):
        return {
            "ok": false,
            "message": "Could not find gba_rules at: " + rules_path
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
