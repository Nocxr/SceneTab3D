@tool
extends EditorPlugin


func _enter_tree() -> void:
	print("Scene Tab 3D plugin loaded")
	scene_changed.connect(_on_scene_changed)


func _exit_tree() -> void:
	scene_changed.disconnect(_on_scene_changed)


func _on_scene_changed(scene_root: Node) -> void:
	print("Scene changed to: ", scene_root)
	call_deferred("_switch_to_3d")


func _switch_to_3d() -> void:
	await get_tree().process_frame
	await get_tree().process_frame

	print("Switching to 3D")
	EditorInterface.set_main_screen_editor("3D")
