@tool
extends EditorPlugin

const MENU_ITEM := "Build GBA ROM (experimental)"


func _enter_tree() -> void:
    add_tool_menu_item(MENU_ITEM, _on_build_gba_rom)


func _exit_tree() -> void:
    remove_tool_menu_item(MENU_ITEM)


func _on_build_gba_rom() -> void:
    push_warning(
        "Godot GBA Exporter is an early scaffold. ROM compilation is not implemented yet."
    )
    print("Godot GBA Exporter: build pipeline is not implemented yet.")
