@tool
extends EditorPlugin

const globSoundtrack = "res://addons/GlobalSoundtrack/GlobalSoundtrack.tscn"

func _enable_plugin() -> void:
	add_autoload_singleton("GlobalSoundtrack",globSoundtrack)
	EnableBus()

func _disable_plugin() -> void:
	remove_autoload_singleton("GlobalSoundtrack")

func EnableBus():
	var busCheckSoundtrack = load(globSoundtrack).instantiate()
	if AudioServer.get_bus_index(busCheckSoundtrack.busName) == -1:
		AudioServer.add_bus()
		var index = AudioServer.bus_count - 1
		AudioServer.set_bus_name(index, busCheckSoundtrack.busName)
		AudioServer.set_bus_send(index,"Master")
		var layOut = ProjectSettings.get_setting("audio/buses/default_bus_layout")
		ResourceSaver.save(AudioServer.generate_bus_layout(),layOut)
	busCheckSoundtrack.free()
