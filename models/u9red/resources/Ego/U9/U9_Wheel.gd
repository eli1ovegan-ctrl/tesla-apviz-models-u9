extends Spatial
func _ready():
	var socket = get_parent()
	if socket == null:
		return
	var rear = "LR" in socket.name or "RR" in socket.name
	$HubFront.visible = not rear
	$HubRear.visible = rear
