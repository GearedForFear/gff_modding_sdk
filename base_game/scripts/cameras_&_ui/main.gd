extends Control


var track: Spatial
var next_tracks := []
var player_amount: int = 1


func _init():
	Global.root_control = self
	AudioServer.set_bus_volume_db(0, linear2db(0.0))


func _ready():
	var directory: Directory = Directory.new()
	if directory.open("user://mods") == OK and directory.list_dir_begin() == OK:
		var next_mod: String = directory.get_next()
		while next_mod != "":
			if ProjectSettings.load_resource_pack("user://mods/" + next_mod):
				var mod_scene: Node = ResourceLoader.load(
						"res://scenes/mod.tscn", "PackedScene").instance()
				add_child(mod_scene)
				mod_scene.modify()
			next_mod = directory.get_next()
	VisualServer.set_default_clear_color(Color.black)
	LoadingManager.prepare()


func play(vehicles: Array, controls: Array):
	#$MaterialManager.set_movement(true)
	var vehicle_data_array := Array()
	for n in player_amount:
		var new_data := VehicleData.instantiate_simple(VehicleData.new(),
				vehicles[n], controls[n])
		vehicle_data_array.append(new_data)
	spawn_world(vehicle_data_array)


func play_next(vehicle_data_array: Array):
	if next_tracks.empty():
		DeletionManager.enable(true)
		MenuManager.go_to("PostGame")
		return
	
	spawn_world(vehicle_data_array)


func spawn_world(vehicle_data_array: Array):
	DeletionManager.enable(true)
	if is_instance_valid(track):
		track.queue_free()
		yield(get_tree(), "idle_frame")
	var upcoming_track: String = "res://scenes/world/tracks/" \
			+ next_tracks.pop_front() + ".tscn"
	track = ResourceLoader.load(upcoming_track, "PackedScene").instance()
	spawn_vehicle(VehicleData.complete_resource_name("fungibber"),
			"TargetStartSpawn", null)
	add_child(track)
	
	var spawns := Array()
	for n in player_amount:
		spawns.append(spawn_vehicle(vehicle_data_array[n].scene_resource,
				"StartSpawns/SpawnPoint" + String(n + 1)
				+ "/Viewport/SpawnPosition", vehicle_data_array[n].controls))
	var bots := ["chains_awe", "suicide_door", "grave_mistake",
			"metal_undertow", "warm_welcome", "turbulence", "eternal_bond",
			"missilodon", "restless", "well_raised", "no_match"]
	for n in 12 - player_amount:
		var viewport: String = "/Viewport"
		if n < 6:
			viewport = ""
		spawn_vehicle(VehicleData.complete_resource_name(bots[n]),
				"StartSpawns/SpawnPoint" + String(12 - n) + viewport
				+ "/SpawnPosition", null)
	MenuManager.go_to("GameplayView").set_views(spawns)


func active(var b: bool):
	OS.set_restart_on_exit(true)
	get_tree().quit()
	return
	if b:
		if $MusicPlayer.is_on_vehicle_select == false:
			$MusicPlayer.start($MusicPlayer.MENU_MUSIC, null)
		else:
			$MusicPlayer.is_on_vehicle_select = false
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		var menu: Control = $AspectRatioContainer/MainMenu
		menu.show()
		menu.get_node("Arcade").grab_focus()
	else:
		for n in [$AspectRatioContainer, $ResolutionMenu, $FOVMenu, $MenuTimer]:
			remove_child(n)
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	visible = b
	set_process(b)


func spawn_vehicle(scene_resource: String, spawn_name: String,
		controls: PlayerControls) -> PlayerContainer:
	var vehicle: Spatial = ResourceLoader.load(scene_resource, "PackedScene")\
			.instance()
	var body: VehicleBody = vehicle.get_node("Body")
	body.track = track
	body.controls = controls
	var spawn = track.get_node(spawn_name)
	spawn.add_child(vehicle)
	return spawn
