@tool
extends EditorExportPlatformExtension

const BuildManager = preload("res://addons/godot_gba/build_manager.gd")

const PLATFORM_NAME := "Game Boy Advance"
const TEMPLATE_DIR := "res://addons/godot_gba/gba_template"

var _build_manager


func _initialize() -> void:
    _build_manager = BuildManager.new()


func _get_name() -> String:
    return PLATFORM_NAME


func _get_os_name() -> String:
    return "Game Boy Advance"


func _get_logo() -> Texture2D:
    var image := Image.create(32, 32, false, Image.FORMAT_RGBA8)
    image.fill(Color(0.20, 0.24, 0.32, 1.0))
    for x in range(6, 26):
        image.set_pixel(x, 7, Color(0.45, 0.85, 0.55, 1.0))
        image.set_pixel(x, 24, Color(0.45, 0.85, 0.55, 1.0))
    for y in range(7, 25):
        image.set_pixel(6, y, Color(0.45, 0.85, 0.55, 1.0))
        image.set_pixel(25, y, Color(0.45, 0.85, 0.55, 1.0))
    return ImageTexture.create_from_image(image)


func _get_platform_features() -> PackedStringArray:
    return PackedStringArray(["gba", "32-bit", "little_endian"])


func _get_preset_features(_preset: EditorExportPreset) -> PackedStringArray:
    return _get_platform_features()


func _get_binary_extensions(_preset: EditorExportPreset) -> PackedStringArray:
    return PackedStringArray(["gba"])


func _get_export_options() -> Array[Dictionary]:
    return [
        {
            "name": "build/clean_before_build",
            "type": TYPE_BOOL,
            "default_value": false
        }
    ]


func _has_valid_export_configuration(_preset: EditorExportPreset, _debug: bool) -> bool:
    var error_text := _build_manager.get_toolchain_error()
    if not error_text.is_empty():
        set_config_error(error_text)
        return false
    set_config_error("")
    return true


func _has_valid_project_configuration(_preset: EditorExportPreset) -> bool:
    # Project compatibility checks will be added as Godot scene conversion is implemented.
    return true


func _can_export(preset: EditorExportPreset, debug: bool) -> bool:
    return _has_valid_export_configuration(preset, debug) and _has_valid_project_configuration(preset)


func _export_project(
    _preset: EditorExportPreset,
    _debug: bool,
    path: String,
    _flags: BitField
) -> Error:
    var template_dir := ProjectSettings.globalize_path(TEMPLATE_DIR)
    var result: Dictionary = _build_manager.build(template_dir)

    if not result.get("ok", false):
        add_message(
            EditorExportPlatform.EXPORT_MESSAGE_TYPE_ERROR,
            "GBA Build",
            str(result.get("message", "Unknown build error."))
        )
        return ERR_CANT_CREATE

    var rom_path := str(result.get("rom_path", ""))
    if not FileAccess.file_exists(rom_path):
        add_message(
            EditorExportPlatform.EXPORT_MESSAGE_TYPE_ERROR,
            "GBA Build",
            "The build finished without producing the expected ROM: " + rom_path
        )
        return ERR_FILE_NOT_FOUND

    var destination_dir := path.get_base_dir()
    var dir_error := DirAccess.make_dir_recursive_absolute(destination_dir)
    if dir_error != OK:
        add_message(
            EditorExportPlatform.EXPORT_MESSAGE_TYPE_ERROR,
            "GBA Export",
            "Could not create export directory: " + destination_dir
        )
        return dir_error

    var rom_data := FileAccess.get_file_as_bytes(rom_path)
    if rom_data.is_empty():
        add_message(
            EditorExportPlatform.EXPORT_MESSAGE_TYPE_ERROR,
            "GBA Export",
            "The generated ROM is empty or could not be read."
        )
        return ERR_FILE_CORRUPT

    var output_file := FileAccess.open(path, FileAccess.WRITE)
    if output_file == null:
        add_message(
            EditorExportPlatform.EXPORT_MESSAGE_TYPE_ERROR,
            "GBA Export",
            "Could not write output ROM: " + path
        )
        return ERR_CANT_CREATE

    output_file.store_buffer(rom_data)
    output_file.close()

    add_message(
        EditorExportPlatform.EXPORT_MESSAGE_TYPE_INFO,
        "GBA Export",
        "Exported the current smoke-test ROM to: " + path
    )
    return OK
