extends Control
class_name PLevel


@export var starting_letter: String
@export var max_time := 6.0
@export var poll_size := 26
@export var poll: Array[String]
@export var rng_seed := 69
@export var star_1_score := 100
@export var star_2_score := 150
@export var star_3_score := 200
@export var background_id := 0
@export var ambience_id: String

@onready var poll_box := %PollBox
@onready var current_word_widget := %CurrentWord
@onready var timer_widget := %TimeBar
@onready var found_words := %FoundWords
@onready var other_buttons := %VBoxOtherButtons
@onready var background := %Background
@onready var score_label: Label = %ScoreLabel
@onready var toast_space := %ToastSpace
@onready var ambience_player: AmbiencePlayer = %AmbiencePlayer
@onready var score_bar: ScoreBar = %ScoreBar


var pack_id: int = 0
var level_id: int = 0
var entered_word_widgets = []
var collected_words = []
var remaining_time := max_time
var is_game_ended := false
var score := 0	
var current_poll: Array[String]
var rng := RandomNumberGenerator.new()
var is_quit_pop_up_active := false
var is_settings_pop_up_active := false
var is_chaos_level := false
var is_fast_level := false
var is_one_shot_level := false

func _ready() -> void:
	# init seed
	rng.seed = rng_seed
	
	# init current_word
	current_word_widget.text = starting_letter
	
	# init letter buttons
	regenerate_current_poll()
	reset_letter_buttons()
	
	# init backspace button
	var bcs_btn := LetterButton.create("<")
	other_buttons.add_child(bcs_btn)
	bcs_btn.pressed.connect(backspace_pressed)
	
	# init enter button
	var ent_btn := LetterButton.create("enter")
	other_buttons.add_child(ent_btn)
	ent_btn.pressed.connect(enter_pressed)
	
	# init timer
	remaining_time = max_time
	timer_widget.max_value = max_time
	timer_widget.value = remaining_time

	# init background
	background.texture = BackgroundManager.BACKGROUND[background_id]
	
	# init ambience
	if ambience_id:
		ambience_player.stream = AudioManager.AMBIENCE[ambience_id]
		ambience_player.setup()

	
	# init hearts
	LifeManager.lock_lives(1)
	
	# init score bar
	score_bar.init_bar(self)

func _process(delta: float) -> void:
	if is_game_ended:
		return
	
	remaining_time -= delta
	timer_widget.value = remaining_time
	if remaining_time <= 0:
		end_level()


func add_letter(letter_btn: LetterButton) -> void:
	current_word_widget.text += letter_btn.letter
	entered_word_widgets.append(letter_btn)
	if is_chaos_level:
		shuffle_poll()


func backspace_pressed() -> void:
	if current_word_widget.text.length() <= 1:
		return
	var last_letter: LetterButton = entered_word_widgets[-1]
	last_letter.activate_button()
	entered_word_widgets.remove_at(len(entered_word_widgets) - 1)
	current_word_widget.text = current_word_widget.text.substr(0, current_word_widget.text.length() - 1)
	
	if is_chaos_level:
		shuffle_poll()


func enter_pressed() -> void:
	var is_valid: bool = Wordbook.is_word_valid(current_word_widget.text)
	if is_valid:
		if collected_words.has(current_word_widget.text):
			ToastMessage.create(toast_space, "Already Found!")
		else:
			collected_words.append(current_word_widget.text)
			found_words.text += current_word_widget.text + "  "
			var word_score: int = Wordbook.calculate_word_value(current_word_widget.text)
			set_score(score + word_score)
			remaining_time += word_score / 10.0
			
			Events.word_submitted.emit(current_word_widget.text)
			
			if is_one_shot_level:
				end_level()
				return
			
			if score >= star_3_score:
				set_score(score + int(remaining_time * 3))
				end_level()
				return
			
			# prepare for next input
			current_word_widget.text = current_word_widget.text[-1]
			regenerate_current_poll()
			entered_word_widgets.clear()
			reset_letter_buttons()
	else:
		ToastMessage.create(toast_space, "Invalid!")
	
	if is_chaos_level:
		shuffle_poll()


func end_level() -> void:
	if is_game_ended:
		return
	
	if is_quit_pop_up_active:
		SceneManager.pop()
		
	if is_settings_pop_up_active:
		SceneManager.pop()
		
	Events.level_ended.emit(self)
	var pop := EndGamePopup.create(self)
	SceneManager.push_node(pop, false)
	is_game_ended = true


func add_time(time: float) -> void:
	remaining_time = min(remaining_time + time, max_time)


func reset_letter_buttons() -> void:
	# clear all
	for child in poll_box.get_children():
		child.queue_free()
	
	# init letter buttons
	for c in current_poll:
		var ltr_btn := LetterButton.create(c)
		poll_box.add_child(ltr_btn)
		ltr_btn.pressed.connect(add_letter.bind(ltr_btn))


func regenerate_current_poll() -> void:
	current_poll = Wordbook.get_random_letters(self)


func set_score(value: int):
	score = value
	score_label.text = str(value)
	score_bar.set_score(score)


func _handle_back() -> void:
	if not is_quit_pop_up_active:
		is_quit_pop_up_active = true
		var pop := EndGameQuestionPopup.create(self)
		SceneManager.push_node(pop, false)


func _on_settings_button_pressed() -> void:
	var node := SettingsPopUp.create(self)
	SceneManager.push_node(node, false)
	is_settings_pop_up_active = true


func shuffle_poll() -> void:
	var children := poll_box.get_children()

	if len(children) < 2:
		return
	
	var num_of_swaps := rng.randi() % len(children)
	if num_of_swaps < 2:
		num_of_swaps = 2
	
	children.shuffle()
	var selected := children.slice(0, num_of_swaps)
	
	var positions: Array[int] = []
	
	for btn in selected:
		positions.append(btn.get_index())
	
	positions.shuffle()
	
	for i in num_of_swaps:
		poll_box.move_child(selected[i], positions[i])
		selected[i].anim_node.play_animation()
