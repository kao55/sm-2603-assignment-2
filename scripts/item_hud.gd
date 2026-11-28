extends CanvasLayer

const ICONS: Array[Texture2D] = [
	preload("res://assets/shield up.png"),
	preload("res://assets/speed buff.png"),
	preload("res://assets/explosion.png"),
]
const ITEM_COLORS := [Color("#79d9ff"), Color("#8ce6b9"), Color("#ff9a68")]

const HEART_PIXELS := [
	"..ooo...ooo..",
	".ohffo.offfo.",
	"ohhfffofffffo",
	"offfffffffffo",
	"offfffffffffo",
	".offfffffffo.",
	"..offfffffo..",
	"...offfffo...",
	"....offfo....",
	".....ofo.....",
	"......o......",
]

var heart_rows: Dictionary[int, HBoxContainer] = {}
var full_heart: ImageTexture
var empty_heart: ImageTexture
var slots: Array[Panel] = []
var normal_styles: Array[StyleBoxFlat] = []
var active_styles: Array[StyleBoxFlat] = []


func _ready() -> void:
	full_heart = _heart_texture(Color("#441e2c"), Color("#ef5260"), Color("#ffd2c3"))
	empty_heart = _heart_texture(Color("#202532"), Color("#434756"), Color("#575c6b"))
	for index in range(ICONS.size()):
		normal_styles.append(_slot_style(Color("#526376"), 2))
		active_styles.append(_slot_style(ITEM_COLORS[index], 4))

	for player_id in [1, 2]:
		_add_health_row(player_id)
		var column := VBoxContainer.new()
		column.mouse_filter = Control.MOUSE_FILTER_IGNORE
		column.add_theme_constant_override("separation", 12)
		$Layout.add_child(column)
		var anchor := Control.PRESET_CENTER_LEFT if player_id == 1 else Control.PRESET_CENTER_RIGHT
		column.set_anchors_and_offsets_preset(anchor, Control.PRESET_MODE_KEEP_SIZE)
		column.grow_horizontal = Control.GROW_DIRECTION_END if player_id == 1 else Control.GROW_DIRECTION_BEGIN
		column.grow_vertical = Control.GROW_DIRECTION_BOTH
		column.position.x += 42.0 if player_id == 1 else -42.0
		for index in range(ICONS.size()):
			_add_slot(column, player_id, index)

	_process(0.0)


func _process(_delta: float) -> void:
	for player_id in [1, 2]:
		var health := int(Global.hp.get(player_id, 0))
		var hearts := heart_rows[player_id]
		for index in range(hearts.get_child_count()):
			var heart := hearts.get_child(index) as TextureRect
			var texture := full_heart if index < health else empty_heart
			if heart.texture != texture:
				heart.texture = texture
		var inventory := Global.get_item_slots(player_id)
		for index in range(ICONS.size()):
			var slot := slots[(player_id - 1) * ICONS.size() + index]
			var kind: int = inventory[index]
			var active := kind >= 0 and Global.is_item_active(player_id, kind)
			var style := active_styles[kind] if active else normal_styles[index]
			if slot.get_theme_stylebox("panel") != style:
				slot.add_theme_stylebox_override("panel", style)
			var content := slot.get_node("Content") as Control
			content.visible = kind >= 0
			if kind < 0:
				continue
			var icon := content.get_node("Icon") as TextureRect
			icon.texture = ICONS[kind]
			var label := content.get_node("Count") as Label
			var count_text := "×%d" % Global.get_item_count(player_id, kind)
			if label.text != count_text:
				label.text = count_text


func _add_health_row(player_id: int) -> void:
	var row := HBoxContainer.new()
	row.name = "Player%dHealth" % player_id
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 12)
	$Layout.add_child(row)
	var anchor := Control.PRESET_TOP_LEFT if player_id == 1 else Control.PRESET_TOP_RIGHT
	row.set_anchors_and_offsets_preset(anchor, Control.PRESET_MODE_KEEP_SIZE)
	row.grow_horizontal = Control.GROW_DIRECTION_END if player_id == 1 else Control.GROW_DIRECTION_BEGIN
	row.position += Vector2(42.0 if player_id == 1 else -42.0, 30.0)
	heart_rows[player_id] = row

	for index in range(int(Global.hp.get(player_id, 0))):
		var heart := TextureRect.new()
		heart.custom_minimum_size = Vector2(65, 55)
		heart.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		heart.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		heart.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		heart.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(heart)


func _heart_texture(outline: Color, fill: Color, highlight: Color) -> ImageTexture:
	var image := Image.create_empty(13, HEART_PIXELS.size(), false, Image.FORMAT_RGBA8)
	var palette := {"o": outline, "f": fill, "h": highlight}
	for y in range(HEART_PIXELS.size()):
		for x in range(13):
			image.set_pixel(x, y, palette.get(HEART_PIXELS[y][x], Color.TRANSPARENT))
	return ImageTexture.create_from_image(image)


func _add_slot(column: VBoxContainer, player_id: int, index: int) -> void:
	var slot := Panel.new()
	slot.custom_minimum_size = Vector2(106, 106)
	slot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	slot.add_theme_stylebox_override("panel", normal_styles[index])
	column.add_child(slot)
	slots.append(slot)

	var content := Control.new()
	content.name = "Content"
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.hide()
	slot.add_child(content)
	content.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var icon := TextureRect.new()
	icon.name = "Icon"
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(icon)
	icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	icon.offset_left = 13
	icon.offset_right = -13
	icon.offset_top = 5
	icon.offset_bottom = -24

	var key := _make_label("Key", _key_label(player_id, index), Color("#d7e0ec"))
	slot.add_child(key)
	key.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT, Control.PRESET_MODE_MINSIZE, 10)

	var count := _make_label("Count", "", Color("#ffffff"))
	count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	content.add_child(count)
	count.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 10)
	count.grow_horizontal = Control.GROW_DIRECTION_BEGIN


func _key_label(player_id: int, index: int) -> String:
	for event in InputMap.action_get_events("item%d_%d" % [index + 1, player_id]):
		if event is InputEventKey:
			var code: Key = event.physical_keycode if event.physical_keycode != 0 else event.keycode
			return OS.get_keycode_string(code)
	return ""


func _make_label(node_name: String, text: String, color: Color) -> Label:
	var label := Label.new()
	label.name = node_name
	label.text = text
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_size_override("font_size", 18)
	label.add_theme_color_override("font_color", color)
	return label


func _slot_style(border: Color, width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.06, 0.08, 0.12, 0.86)
	style.border_color = border
	style.set_border_width_all(width)
	style.set_corner_radius_all(8)
	return style
