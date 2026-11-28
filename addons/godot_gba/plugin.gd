@tool
extends EditorPlugin

const BuildManager = preload("res://addons/godot_gba/build_manager.gd")
const ExportPlatform = preload("res://addons/godot_gba/export_platform.gd")
const MENU_ITEM := "Build GBA ROM (experimental)"

var _build_manager
var _export_platform


func _enter_tree() -> void:
    _build_manager = BuildManager.new()
    _export_platform = ExportPlatform.new()
    add_export_platform(_export_platform)
    add_tool_menu_item(MENU_ITEM, _on_build_gba_rom)


func _exit_tree() -> void:
    remove_tool_menu_item(MENU_ITEM)
    if _export_platform != null:
        remove_export_platform(_export_platform)
        _export_platform = null


func _on_build_gba_rom() -> void:
    var template_dir := ProjectSettings.globalize_path(
        "res://addons/godot_gba/gba_template"
    )
    var result: Dictionary = _build_manager.build(template_dir)

    if not result.get("ok", false):
        push_error(
            "Godot GBA Exporter: " + str(result.get("message", "Unknown build error."))
        )
        return

    var rom_path := str(result.get("rom_path", ""))
    if not FileAccess.file_exists(rom_path):
        push_error(
            "Godot GBA Exporter: build command completed, but the expected ROM was not found at "
            + rom_path
        )
        return

    print("Godot GBA Exporter: ROM built successfully: " + rom_path)
    print(str(result.get("message", "")))
