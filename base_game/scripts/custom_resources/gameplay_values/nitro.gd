class_name Nitro
extends Boost


func use(vehicle: VehicleBody, input: int) -> float:
	if input == Inputs.PRESSED or input == Inputs.JUST_PRESSED:
		if vehicle.get_node("WheelBackLeft").is_in_contact() \
				or vehicle.get_node("WheelBackRight").is_in_contact():
			vehicle.apply_impulse(
					-vehicle.transform.basis.y * vehicle.weight / 200,
					vehicle.transform.basis.z * 2)
		set_effects(vehicle, true)
		return force
	elif input == Inputs.JUST_RELEASED:
		set_effects(vehicle, false)
	return 0.0


func set_effects(vehicle: VehicleBody, enable: bool):
	vehicle.get_node("LoopingAudio/NitroAudio").stream_paused = not enable
	for n in vehicle.get_node("NitroParticles").get_children():
		n.emitting = enable
