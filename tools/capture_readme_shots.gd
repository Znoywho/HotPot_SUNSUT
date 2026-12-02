extends SceneTree
## Chụp bộ ảnh cho README (docs/screenshots/*.png, 1280x720) từ game thật, ở trạng thái Ngày 8 đã nâng cấp.
## Chạy (dùng thư mục dữ liệu riêng để không đụng save / settings thật):
##   XDG_DATA_HOME=/tmp/hotpot_readme godot --path . -s tools/capture_readme_shots.gd
## Không chạy được --headless (cần vẽ thật để chụp). Trên niri cửa sổ bị ép dọc nên ép khung hình 1280x720 (KEEP).
## Ảnh đánh nhau và chuyển cảnh chụp liên tiếp nhiều khung vào BURST_DIR; chọn khung đẹp rồi chép đè battle.png / battle_crit.png / transition_evening.png.
## logo.png và cover_630x500.png không chụp ở đây (vẽ bằng tools/make_title_logo.py, tools/make_cover.py).

const OUT_DIR := "res://docs/screenshots/"
const BURST_DIR := "user://readme_burst/"
const BASE := Vector2i(1280, 720)

var _dm: Node
var _gs: Node


## Dựng màn chính, ép khung hình ngang rồi chạy kịch bản chụp.
func _initialize() -> void:
	root.content_scale_size = BASE
	root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	change_scene_to_file.call_deferred("res://scenes/main_menu/main_menu.tscn")
	_run.call_deferred()


## Mỗi khung hình: giấu lớp "Xoay ngang điện thoại" (đọc kích thước cửa sổ thật nên vẫn hiện trên máy này).
func _process(_delta: float) -> bool:
	for label in root.find_children("*", "Label", true, false):
		if label.text.begins_with("Xoay ngang") and label.get_parent() is CanvasItem:
			label.get_parent().modulate.a = 0.0
	return false


## Kịch bản: menu -> săn + đánh -> nấu -> chuyển cảnh -> bán + dọn -> cửa hàng.
func _run() -> void:
	var how_to_play: Script = load("res://scenes/common/how_to_play.gd")
	for phase in how_to_play.PAGES:
		how_to_play.mark_seen(phase) # để bảng Cách chơi không tự che ảnh
	how_to_play.mark_tutorial_done() # không vào Ngày 0
	await _wait(1.5)
	await _shot("main_menu")
	_dm = root.get_node("DayManager")
	_gs = root.get_node("GameState")
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(BURST_DIR))
	_setup_day8()

	await _capture_hunt()
	await _capture_cook()
	await _capture_sell()
	await _capture_shop()
	print("Xong. Ảnh đánh nhau từng khung: ", ProjectSettings.globalize_path(BURST_DIR))
	quit()


## Trạng thái Ngày 8: đã nâng bàn, bếp, nồi, nhân viên, nội thất, có vũ khí, thú cưỡi và đồ trang trí.
func _setup_day8() -> void:
	_gs.reset_new_game()
	_gs.day = 8
	_gs.kpi_target = 2_400_000
	_gs.money = 3_850_000
	var levels := {"tables": 6, "stove": 3, "pot": 3, "staff": 2, "furniture": 3, "knife": 2, "armor": 2, "sharp_mind": 1, "mount": 1}
	for id in levels:
		_gs.set_upgrade_level(id, levels[id])
	_gs.tables_floor1 = 10 # = tables.tres values[6]; shop.gd đặt giá trị này khi mua
	_gs.weapons_owned.append("cleaver")
	_gs.equipped_weapon = "cleaver"
	var decor := {"clock": "clock_gold", "painting": "painting_mountain", "shelf": "shelf_wine", "cat": "cat_gold", "corner": "corner_aquarium", "door": "door_phuc"}
	for slot in decor:
		_gs.decor_owned.append(decor[slot])
		_gs.decor_placed[slot] = decor[slot]
	_gs.money_changed.emit(_gs.money)


## Săn: bản đồ bụi cỏ, bảng Cách chơi dạng thẻ ảnh; rồi vào trận chụp Cắt thái và chí mạng.
func _capture_hunt() -> void:
	await _go(1) # DayManager.Phase.HUNT
	var hunt: Node = current_scene
	await _shot("hunt_map")

	var panel: Node = load("res://scenes/common/how_to_play.gd").new(1)
	root.add_child(panel)
	await _wait(1.0)
	await _shot("how_to_play")
	panel.close()
	await _wait(0.6)

	hunt._start_fight(0)
	var battle: Node = hunt._battle
	await _wait_input(battle)
	for c in battle.controller.battle.enemies:
		c.max_hp = 240 # quái không gục giữa chừng, số máu vẫn trông thật
		c.hp = 240
	battle._on_skill_pressed(1) # Thái lát
	await _burst("battle", 1.2)
	await _wait_input(battle)
	battle.controller.player.crit_chance = 1.0
	battle._on_skill_pressed(0) # đánh thường, chắc chắn chí mạng
	await _burst("battle_crit", 1.2)


## Nấu: bếp có sẵn nguyên liệu đã sơ chế, vài nồi đang nấu.
func _capture_cook() -> void:
	for id in ["tomato", "beef", "mushroom", "enoki", "chili", "shrimp", "greens"]:
		_gs.add_item(id, 6)
		_gs.add_prepped(id, 4, -1, false, 2)
	await _go(2) # DayManager.Phase.COOK
	await _wait(0.5)
	await _shot("cook")


## Chuyển cảnh sang chiều tối, rồi quán đông khách, bảng Dọn dẹp.
func _capture_sell() -> void:
	_gs.add_broth("tomato_broth", 8)
	_gs.add_broth("mushroom_broth", 8)
	_dm.go_to(3) # DayManager.Phase.SELL
	await _burst("transition_evening", 3.0) # cả lúc bọt sôi + chữ tên buổi rơi xuống; chọn khung chữ đã hiện đủ
	while _dm._transitioning:
		await _wait(0.2)
	await _wait(1.0)
	var sell: Node = current_scene
	for i in 5:
		sell._try_spawn_group()
	await _wait(3.0)
	for i in 3:
		if i < sell.tables.size():
			await sell._seat_at(sell.tables[i])
	await _wait(1.5)
	sell._spawn_mess("trash", Vector2(560, 560))
	sell._spawn_mess("puddle", Vector2(760, 600))
	await _wait(0.8)
	await _shot("sell")
	sell._open_clean_panel("table", "Bàn 1", func(_g: int) -> void: pass, func() -> void: pass)
	await _wait(1.0)
	await _shot("clean_panel")


## Cửa hàng: tab mặc định, Trang trí, Vũ khí, Thú cưỡi.
func _capture_shop() -> void:
	await _go(5) # DayManager.Phase.SHOP
	var shop: Node = current_scene
	await _wait(0.6)
	await _shot("shop")
	shop._select_tab(shop.TAB_DECOR)
	await _wait(0.6)
	await _shot("shop_decor")
	shop._select_group(1, false)
	shop._select_tab(shop.TAB_WEAPONS)
	await _wait(0.6)
	await _shot("shop_weapons")
	shop._select_tab(shop.TAB_MOUNT)
	await _wait(0.6)
	await _shot("shop_mount")


## Chờ tới lượt người chơi chọn chiêu (qua màn chào trận / lượt quái).
func _wait_input(battle: Node) -> void:
	var waited := 0.0
	while not battle._waiting_input and waited < 20.0:
		await _wait(0.1)
		waited += 0.1
	await _wait(0.3)


## Chụp liên tiếp trong `sec` giây vào BURST_DIR/<name>_NN.png để chọn đúng khung có hiệu ứng.
func _burst(name: String, sec: float) -> void:
	var i := 0
	var start := Time.get_ticks_msec()
	while Time.get_ticks_msec() - start < sec * 1000.0:
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png(ProjectSettings.globalize_path(BURST_DIR + "%s_%02d.png" % [name, i]))
		i += 1


## Sang buổi `phase` (số của DayManager.Phase) rồi chờ chuyển cảnh xong.
func _go(phase: int) -> void:
	_dm.go_to(phase)
	await _wait(0.5)
	while _dm._transitioning:
		await _wait(0.2)
	await _wait(1.2)


## Chụp màn hiện tại thành docs/screenshots/<name>.png.
func _shot(name: String) -> void:
	await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	if image.get_size() != BASE:
		image.resize(BASE.x, BASE.y, Image.INTERPOLATE_NEAREST)
	image.save_png(ProjectSettings.globalize_path(OUT_DIR + name + ".png"))
	print("chụp ", name)


## Chờ `sec` giây (chạy cả khi game tạm dừng).
func _wait(sec: float) -> void:
	await create_timer(sec, true, false, true).timeout
