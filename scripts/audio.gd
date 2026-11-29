extends Node
var bgmPlayer = null


func bgmPlay(bgm: AudioStream):
	if is_instance_valid(bgmPlayer):
		bgmPlayer.stop()
		bgmPlayer.queue_free()
	bgmPlayer = AudioStreamPlayer.new()
	add_child(bgmPlayer)
	bgmPlayer.stream = bgm
	bgmPlayer.play()
		
func sfxPlay(sfx: AudioStream):
	var sfxPlayer = AudioStreamPlayer.new()
	add_child(sfxPlayer)
	sfxPlayer.stream = sfx
	sfxPlayer.finished.connect(sfxPlayer.queue_free)
	sfxPlayer.play()
