extends Node


const RENEW_TIME: float = 60.0 * 10
const MAX_LIVES := 5

var cur_lives := MAX_LIVES
var locked_lives := 0
var _is_renewing := false
var is_renewing := false:
	set(value):
		_is_renewing = value
		if value:
			renew_started.emit()
		else:
			renew_ended.emit()
	get():
		return _is_renewing

var cur_renew_time := 0.0

signal life_changed
signal renew_started
signal renew_ended

func _ready() -> void:
	renew_lives_from(SaveManager.data.renew_timestamp)
	
	AdManager.reward_recieved.connect(reward_recieved)
	Events.level_ended.connect(on_level_ended)


func _process(delta: float) -> void:
	_process_renew(delta)


func _process_renew(delta: float) -> void:
	if not is_renewing:
		return
	
	cur_renew_time -= delta
	
	if cur_renew_time <= 0:
		add_lives(1)
		
		if cur_lives < MAX_LIVES:
			cur_renew_time = RENEW_TIME
			SaveManager.data.renew_timestamp = Time.get_unix_time_from_system()
			SaveManager.save_game()
		else:
			is_renewing = false
			SaveManager.save_game()


func check_lives() -> bool:
	if OS.has_feature("editor"):
		return true
	
	return cur_lives > 0


func set_lives(num: int) -> void:
	cur_lives = min(max(num, 0), MAX_LIVES)
	if not is_renewing and cur_lives < MAX_LIVES:
		is_renewing = true
		SaveManager.data.hearts = cur_lives
		SaveManager.data.renew_timestamp = Time.get_unix_time_from_system()
		cur_renew_time = RENEW_TIME
		
	SaveManager.data.hearts = cur_lives
	SaveManager.save_game()
	
	
	life_changed.emit()


func add_lives(num: int) -> void:
	set_lives(cur_lives + num)


func reward_recieved() -> void:
	set_lives(cur_lives + 1)


func lock_lives(num: int) -> void:
	locked_lives = clampi(num, 0, cur_lives)
	
	# we do this in case of hard-quits
	SaveManager.data.hearts = cur_lives - locked_lives
	
	if not is_renewing:
		SaveManager.data.renew_timestamp = Time.get_unix_time_from_system()
	
	SaveManager.save_game()


func release_lives() -> void:
	locked_lives = 0
	SaveManager.data.hearts = cur_lives
	SaveManager.save_game()
	

func kill_locked_lives() -> void:
	var num := locked_lives * -1
	release_lives()
	add_lives(num)


func renew_lives_from(timestamp: float) -> void:
	cur_lives = SaveManager.data.hearts
	
	var now := Time.get_unix_time_from_system()
	var delta_time := now - timestamp
	var new_lives := int(delta_time / RENEW_TIME)
	
	cur_lives = min(cur_lives + new_lives, MAX_LIVES)
	
	if cur_lives < MAX_LIVES:
		is_renewing = true
		cur_renew_time = RENEW_TIME - fmod(delta_time, RENEW_TIME)
		SaveManager.data.renew_timestamp = timestamp + new_lives * RENEW_TIME
		SaveManager.data.renew_timestamp = now - fmod(delta_time, RENEW_TIME)
	SaveManager.data.hearts = cur_lives
	SaveManager.save_game()


func on_level_ended(level: PLevel) -> void:
	if level.score >= level.star_1_score:
		LifeManager.release_lives()
	else:
		LifeManager.kill_locked_lives()
