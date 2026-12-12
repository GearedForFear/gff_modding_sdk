extends Label3D


const FIRST_PLACE := Color("ffdc67")

export var height: float = 2.0


func _enter_tree():
	match get_node("../../../../..").name:
		"SpawnPoint1":
			layers = 2
			get_node("../CameraBase/Camera").cull_mask -= 2
		"SpawnPoint2":
			layers = 4
			get_node("../CameraBase/Camera").cull_mask -= 4
		"SpawnPoint3":
			layers = 8
			get_node("../CameraBase/Camera").cull_mask -= 8
		"SpawnPoint4":
			layers = 16
			get_node("../CameraBase/Camera").cull_mask -= 16
		"SpawnPoint5":
			layers = 32
			get_node("../CameraBase/Camera").cull_mask -= 32
		"SpawnPoint6":
			layers = 64
			get_node("../CameraBase/Camera").cull_mask -= 64
		_: # for Eternal Bond halves
			match get_node("../../../../../../..").name:
				"SpawnPoint1":
					layers = 2
				"SpawnPoint2":
					layers = 4
				"SpawnPoint3":
					layers = 8
				"SpawnPoint4":
					layers = 16
				"SpawnPoint5":
					layers = 32
				"SpawnPoint6":
					layers = 64


func _physics_process(_delta):
	global_translation = get_parent().global_translation + Vector3(0, height, 0)


func update_scores():
	var record: ScoreboardRecord = get_parent().scoreboard_record
	visible = record.score != 0
	if record.score == 0:
		return
	text = String(record.score) + "€"
	if record.rank == 1:
		modulate = FIRST_PLACE
	else:
		modulate = Color.white
