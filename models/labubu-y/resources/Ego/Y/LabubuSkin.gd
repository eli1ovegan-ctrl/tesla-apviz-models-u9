extends Node
# Labubu 车身皮肤自动应用脚本
# 通过车辆控制脚本（Vehicle/Model_3.gd）的官方换肤管线 set_car_skin()
# 应用本包自带的 Labubu 膜贴图（UV2 通道，与原厂春节膜同一渲染管线）。

const SKIN := "labubu"
const CHECK_INTERVAL := 3.0

var _timer: Timer

func _ready() -> void:
	_timer = Timer.new()
	_timer.one_shot = false
	_timer.wait_time = CHECK_INTERVAL
	_timer.connect("timeout", self, "_ensure_skin")
	add_child(_timer)
	# 等 Vehicle 脚本的 _ready 建好车漆材质后再应用（子节点 _ready 先于父节点）
	_timer.start()

func _ensure_skin() -> void:
	var vehicle = get_parent()
	if vehicle == null or not vehicle.has_method("set_car_skin"):
		return
	# 车漆材质尚未初始化时继续等待
	if vehicle.get("skybox_paint_material") == null:
		return
	# 已是目标皮肤则不动；apviz 若重置过皮肤（desired_skin 变化）则重新应用
	if vehicle.get("desired_skin") == SKIN:
		return
	vehicle.set_car_skin(SKIN, true)
