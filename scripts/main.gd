extends Control

const INK := Color("#171717")
const SAND := Color("#afa17a")
const ROAD := Color("#929292")
const PANEL := Color("#f0f0f0")
const YELLOW := Color("#fff45c")
const BLUE := Color("#13a9f5")
const GREEN := Color("#35df37")

var coins := 138
var gems := 0
var stars := 28
var level := 1
var wave := 1
var troop_power := 138
var auto_battle := true
var message := "Tes soldats attendent tes ordres."
var elapsed := 0.0

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_create_button("COMBATTRE", Vector2(452, 1128), Vector2(220, 82), BLUE, _battle)
	_create_button("AMÉLIORER", Vector2(48, 1128), Vector2(220, 82), YELLOW, _upgrade)
	_create_button("AUTO : ON", Vector2(42, 1018), Vector2(132, 62), GREEN, _toggle_auto)
	_create_button("RÉCOMPENSE", Vector2(490, 1018), Vector2(180, 62), Color("#ffb34d"), _reward)
	queue_redraw()

func _create_button(caption: String, at: Vector2, dimensions: Vector2, tint: Color, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.position = at
	button.size = dimensions
	button.add_theme_font_size_override("font_size", 22)
	button.add_theme_color_override("font_color", INK)
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	var normal := StyleBoxFlat.new()
	normal.bg_color = tint
	normal.border_color = INK
	normal.set_border_width_all(4)
	normal.corner_radius_top_left = 16
	normal.corner_radius_top_right = 16
	normal.corner_radius_bottom_left = 16
	normal.corner_radius_bottom_right = 16
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate()
	hover.bg_color = tint.darkened(0.12)
	button.add_theme_stylebox_override("hover", hover)
	button.pressed.connect(action)
	add_child(button)

func _process(delta: float) -> void:
	elapsed += delta
	if auto_battle and elapsed >= 2.5:
		elapsed = 0.0
		coins += 2
		queue_redraw()

func _battle() -> void:
	wave += 1
	coins += 15
	stars += 1
	message = "Victoire ! Vague %d terminée." % (wave - 1)
	queue_redraw()

func _upgrade() -> void:
	if coins >= 25:
		coins -= 25
		level += 1
		troop_power += 12
		message = "Unité améliorée au niveau %d !" % level
	else:
		message = "Il faut 25 pièces pour améliorer."
	queue_redraw()

func _toggle_auto() -> void:
	auto_battle = not auto_battle
	message = "Combat automatique activé." if auto_battle else "Combat automatique désactivé."
	queue_redraw()

func _reward() -> void:
	coins += 50
	gems += 1
	message = "Récompense reçue : 50 pièces et 1 gemme."
	queue_redraw()

func _draw() -> void:
	var font := ThemeDB.fallback_font
	# Sand-colored game world and the central battle lane.
	draw_rect(Rect2(0, 0, 720, 1280), SAND)
	draw_rect(Rect2(0, 390, 720, 330), ROAD)
	draw_line(Vector2(0, 390), Vector2(720, 390), INK, 5)
	draw_line(Vector2(0, 720), Vector2(720, 720), INK, 5)
	# Decorative stones, cactus, dry tree and barrels.
	draw_colored_polygon(PackedVector2Array([Vector2(145, 790), Vector2(205, 738), Vector2(264, 766), Vector2(280, 815), Vector2(152, 824)]), Color("#aeb6d1"))
	draw_circle(Vector2(110, 340), 36, Color("#bd8979"))
	draw_line(Vector2(110, 340), Vector2(82, 280), Color("#5e3931"), 13)
	draw_line(Vector2(110, 340), Vector2(150, 278), Color("#5e3931"), 13)
	_draw_barrel(Vector2(324, 348))
	_draw_barrel(Vector2(680, 748))
	# Enemy creature.
	draw_circle(Vector2(205, 555), 30, Color("#333b3d"))
	draw_circle(Vector2(175, 536), 14, Color("#333b3d"))
	draw_line(Vector2(175, 540), Vector2(155, 508), INK, 8)
	draw_line(Vector2(212, 562), Vector2(238, 592), INK, 8)
	# Friendly troop groups, with simple cartoon helmets and backpacks.
	for x in [320.0, 385.0, 545.0]:
		for y in [490.0, 555.0, 620.0]:
			_draw_soldier(Vector2(x, y), x > 500.0)
	# Top HUD.
	_draw_panel(Rect2(28, 24, 275, 76), Color("#403b2e"))
	draw_circle(Vector2(65, 62), 29, Color("#e4d7b5"))
	draw_colored_polygon(PackedVector2Array([Vector2(50, 72), Vector2(48, 48), Vector2(60, 36), Vector2(78, 42), Vector2(81, 72)]), Color("#66bd76"))
	_draw_text("FRONTLINE", Vector2(110, 54), 25, Color.WHITE)
	_draw_text("⚔ %dk" % troop_power, Vector2(110, 83), 24, Color("#ffcc52"))
	_draw_panel(Rect2(430, 30, 250, 62), Color("#242424"))
	_draw_text("★ %d" % coins, Vector2(455, 72), 28, Color("#ffcf37"))
	_draw_text("GEMMES %d" % gems, Vector2(505, 122), 19, INK)
	# Battle progress.
	_draw_text("BATAILLE  %d-%02d" % [int(wave / 10) + 1, (wave % 10) + 1], Vector2(225, 180), 34, Color.WHITE)
	draw_line(Vector2(255, 220), Vector2(460, 220), INK, 12)
	draw_line(Vector2(255, 220), Vector2(460, 220), Color.WHITE, 6)
	for x in [255.0, 355.0, 460.0]:
		draw_circle(Vector2(x, 220), 16, BLUE if x == 255.0 else Color.WHITE)
		draw_circle(Vector2(x, 220), 16, INK, false, 4)
	# Status and lower upgrade panel.
	_draw_text("ZONE DE COMBAT", Vector2(250, 430), 20, Color("#333333"))
	_draw_text("PIERRES • CACTUS • BARILS", Vector2(175, 875), 19, INK)
	_draw_panel(Rect2(0, 920, 720, 360), PANEL)
	_draw_text("AMÉLIORATIONS", Vector2(235, 966), 29, INK)
	for i in range(5):
		var x := 38.0 + float(i) * 137.0
		_draw_panel(Rect2(x, 990, 112, 98), YELLOW)
		draw_circle(Vector2(x + 56, 1030), 22, Color("#6a725d"))
		_draw_text("Niv.%d" % (level + i), Vector2(x + 22, 1072), 20, INK)
	_draw_text("LIGUE BRONZE     ★ %d" % stars, Vector2(190, 1108), 22, INK)
	_draw_text(message, Vector2(45, 1230), 17, Color("#3d3d3d"))

func _draw_panel(rect: Rect2, fill: Color) -> void:
	draw_rect(rect, INK)
	draw_rect(Rect2(rect.position + Vector2(4, 4), rect.size - Vector2(8, 8)), fill)

func _draw_text(value: String, at: Vector2, size: int, tint: Color) -> void:
	draw_string(ThemeDB.fallback_font, at, value, HORIZONTAL_ALIGNMENT_LEFT, -1, size, tint)

func _draw_barrel(at: Vector2) -> void:
	draw_rect(Rect2(at.x - 15, at.y - 28, 30, 54), Color("#1883b4"))
	for y in [at.y - 12, at.y + 8]:
		draw_line(Vector2(at.x - 15, y), Vector2(at.x + 15, y), INK, 3)
	draw_arc(at, 15, 0, TAU, 32, INK, 3)

func _draw_soldier(at: Vector2, enemy: bool) -> void:
	var uniform := Color("#d34c42") if enemy else Color("#40515a")
	draw_rect(Rect2(at.x - 17, at.y - 5, 34, 34), uniform)
	draw_circle(at + Vector2(0, -19), 17, Color("#e6b28a"))
	draw_rect(Rect2(at.x - 19, at.y - 36, 38, 12), Color("#343434"))
	draw_rect(Rect2(at.x - 13, at.y - 43, 26, 10), Color("#4c555a"))
	draw_line(at + Vector2(15, 5), at + Vector2(34, 23), INK, 6)
	draw_circle(at + Vector2(-5, -20), 2, INK)
	draw_circle(at + Vector2(5, -20), 2, INK)
