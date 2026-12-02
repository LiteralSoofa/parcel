extends Node


const ACHIEVEMENTS: Dictionary[String, AchievementData] = {
	"CgkIt67spawREAIQAw": preload("res://assets/achievements/a100.tres"),
	"CgkIt67spawREAIQBA": preload("res://assets/achievements/a1000.tres"),
	"CgkIt67spawREAIQCA": preload("res://assets/achievements/emu.tres"),
	"CgkIt67spawREAIQCQ": preload("res://assets/achievements/first_step.tres"),
	"CgkIt67spawREAIQAQ": preload("res://assets/achievements/first_word.tres"),
	"CgkIt67spawREAIQBg": preload("res://assets/achievements/heartbreak.tres"),
	"CgkIt67spawREAIQBw": preload("res://assets/achievements/sssss.tres"),
	"CgkIt67spawREAIQBQ": preload("res://assets/achievements/title.tres"),
}

var _ach_sssss_progress := 0

func _ready() -> void:
	GodotPlayGameServices.initialize()
	_connect_signals()
	sync_achievements()


func sync_achievements() -> void:
	pass


func _connect_signals() -> void:
	# a100
	if not is_achievement_done("CgkIt67spawREAIQAw"):
		Events.word_submitted.connect(
			func (word: String):
				increment("CgkIt67spawREAIQAw")
		)
	
	# a1000
	if not is_achievement_done("CgkIt67spawREAIQBA"):
		Events.word_submitted.connect(
			func (word: String):
				increment("CgkIt67spawREAIQBA")
		)
	
	# emu
	if not is_achievement_done("CgkIt67spawREAIQCA"):
		Events.word_submitted.connect(
			func (word: String):
				if word == "EMU" or word == "EMUS":
					unlock("CgkIt67spawREAIQCA")
		)
	
	# first step
	if not is_achievement_done("CgkIt67spawREAIQCQ"):
		Events.new_level_unlocked.connect(
			func (pack_id: int, level_id: int):
				if pack_id == 0:
					set_steps("CgkIt67spawREAIQCQ", level_id + 1)
		)
	
	# first word
	if not is_achievement_done("CgkIt67spawREAIQAQ"):
		Events.word_submitted.connect(
			func (word: String):
				unlock("CgkIt67spawREAIQAQ")
		)
	
	# heartbreak
	if not is_achievement_done("CgkIt67spawREAIQBg"):
		LifeManager.life_changed.connect(
			func ():
				if LifeManager.cur_lives <= 0:
					unlock("CgkIt67spawREAIQBg")
		)
	
	# sssss
	if not is_achievement_done("CgkIt67spawREAIQBw"):
		Events.word_submitted.connect(
			func (word: String):
				if word.begins_with("S") and word.ends_with("S"):
					_ach_sssss_progress += 1
				
				if _ach_sssss_progress >= 5:
					unlock("CgkIt67spawREAIQBw")
		)
	
	# title
	if not is_achievement_done("CgkIt67spawREAIQBQ"):
		Events.word_submitted.connect(
			func (word: String):
				if word == "PARCEL":
					unlock("CgkIt67spawREAIQBQ")
		)


func is_achievement_done(achievement_id: String) -> bool:
	if not SaveManager.data.achievements.has(achievement_id):
		return false
		
	return SaveManager.data.achievements[achievement_id] >= ACHIEVEMENTS[achievement_id].target


func unlock(achievement_id: String) -> void:
	SaveManager.data.achievements[achievement_id] = ACHIEVEMENTS[achievement_id].target
	SaveManager.save_game()
	
	# Google Play sync
	AchievementsClient.unlock_achievement(achievement_id)


func increment(achievement_id: String, amount: int = 1, force_save: bool = false) -> void:
	var should_save = force_save if force_save else amount >= 5
	
	if SaveManager.data.achievements.has(achievement_id):
		SaveManager.data.achievements[achievement_id] += amount
	else:
		SaveManager.data.achievements[achievement_id] = amount
	
	if should_save or is_achievement_done(achievement_id):
		SaveManager.save_game()
	
	# Google Play sync
	AchievementsClient.increment_achievement(achievement_id, amount)


func set_steps(achievement_id: String, steps: int) -> void:
	SaveManager.data.achievements[achievement_id] = steps
	SaveManager.save_game()
	
	# Google Play sync
	AchievementsClient.set_achievement_steps(achievement_id, steps)


func show_achievements() -> void:
	AchievementsClient.show_achievements()
