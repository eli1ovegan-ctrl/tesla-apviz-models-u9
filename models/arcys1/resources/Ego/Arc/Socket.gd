extends Spatial
func _ready():
 var slot = get_parent().name
 for part in get_children():
  part.visible = slot == "Wheel_" + part.name + "_Spatial"
