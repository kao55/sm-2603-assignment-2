extends Control

@export var game_over_mode := false

const TITLE := "SLIME ARENA"
const GLYPHS := {
	"G": [14, 17, 16, 23, 17, 17, 14],
	"O": [14, 17, 17, 17, 17, 17, 14],
	"V": [17, 17, 17, 17, 17, 10, 4],
	"S": [31, 16, 16, 31, 1, 1, 31],
	"L": [16, 16, 16, 16, 16, 16, 31],
	"I": [31, 4, 4, 4, 4, 4, 31],
	"M": [17, 27, 21, 21, 17, 17, 17],
	"E": [31, 16, 16, 30, 16, 16, 31],
	"A": [14, 17, 17, 31, 17, 17, 17],
	"R": [30, 17, 17, 30, 20, 18, 17],
	"N": [17, 25, 25, 21, 19, 19, 17],
	" ": [0, 0, 0, 0, 0, 0, 0],
}

@onready var start_button: Button = $Center/Content/Row/Buttons/StartGame
@onready var quit_button: Button = $Center/Content/Row/Buttons/Quit


func _ready() -> void:
	get_tree().paused = false
	$Center/Content/Title.texture = _make_title("GAME OVER" if game_over_mode else TITLE)
	if game_over_mode:
		var portrait := AtlasTexture.new()
		portrait.atlas = preload("res://assets/menu_slime_portraits.png")
		portrait.region = Rect2(100 if Global.winner_id == 1 else 955, 75, 720, 760)
		portrait.filter_clip = true
		$Center/Content/WinnerPortrait.texture = portrait
		$Center/Content/WinnerLabel.text = "PLAYER %d WINS!" % Global.winner_id
	var font := SystemFont.new()
	font.font_names = PackedStringArray(["Courier New", "monospace"])
	font.font_weight = 700
	if game_over_mode:
		$Center/Content/WinnerLabel.add_theme_font_override("font", font)
	for button in [start_button, quit_button]:
		button.add_theme_font_override("font", font)
		button.add_theme_font_size_override("font_size", 32)
		button.add_theme_stylebox_override("normal", _button_style(Color("#161c29"), Color("#677c95")))
		button.add_theme_stylebox_override("hover", _button_style(Color("#2d3545"), Color("#fbe1a2")))
		button.add_theme_stylebox_override("pressed", _button_style(Color("#392b33"), Color("#ffac68")))
		var focus := _button_style(Color.TRANSPARENT, Color("#fbe1a2"))
		focus.draw_center = false
		button.add_theme_stylebox_override("focus", focus)
	start_button.pressed.connect(_start_game)
	quit_button.pressed.connect(get_tree().quit)
	start_button.grab_focus()


func _start_game() -> void:
	var error := get_tree().change_scene_to_file("res://scenes/main.tscn")
	if error != OK:
		push_error("Unable to open the arena: %s" % error_string(error))


func _make_title(title: String) -> ImageTexture:
	var image := Image.create_empty(title.length() * 6 + 2, 10, false, Image.FORMAT_RGBA8)
	for index in range(title.length()):
		var glyph: Array = GLYPHS[title[index]]
		for y in range(glyph.size()):
			for x in range(5):
				if int(glyph[y]) & (1 << (4 - x)):
					image.set_pixel(index * 6 + x + 1, y + 1, Color("#6f3735"))
	for index in range(title.length()):
		var glyph: Array = GLYPHS[title[index]]
		for y in range(glyph.size()):
			for x in range(5):
				if int(glyph[y]) & (1 << (4 - x)):
					image.set_pixel(index * 6 + x + 1, y, Color("#ffe4a8") if y < 4 else Color("#ffb56f"))
	return ImageTexture.create_from_image(image)


func _button_style(fill: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(4)
	style.anti_aliasing = false
	return style
