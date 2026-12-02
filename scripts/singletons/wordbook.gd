extends Node

var dictionary: Dictionary = load("res://assets/data/word-list-by-letter-and-length.json").data
var letter_points := {
	"E": 1,
	"T": 1,
	"A": 1,
	"O": 1,
	"I": 1,
	"N": 2,
	"S": 2,
	"H": 2,
	"R": 2,
	"D": 2,
	"L": 3,
	"C": 3,
	"U": 3,
	"M": 3,
	"W": 4,
	"F": 4,
	"G": 4,
	"Y": 4,
	"P": 5,
	"B": 5,
	"V": 5,
	"K": 5,
	"J": 6,
	"X": 6,
	"Q": 6,
	"Z": 6,
}
var alphabet := "abcdefghijklmnopqrstuvwxyz".to_upper()


func calculate_word_value(word: String) -> int:
	var value := 0
	for c in word:
		value += letter_points[c]
	return value


func is_word_valid(word: String) -> bool:
	if len(word) < 3 or len(word) > 8:
		return false
		
	return dictionary[word[0]][str(len(word))].has(word)


func calculate_word_time(word: String) -> float:
	var time: float = calculate_word_value(word)
	time += word.length() / 2.5
	return time


func get_random_letters(level: PLevel) -> Array[String]:
	var arr: Array[String] = []
	
	for n in range(level.poll_size):
		var idx := level.rng.randi() % len(level.poll)
		arr.append(level.poll[idx])
	
	arr.sort()
	
	return arr
