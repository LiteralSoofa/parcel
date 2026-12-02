extends Resource
class_name SaveData

@export var version_code: int = 0
@export var hearts: int = 5
@export var renew_timestamp: float = 0
@export var level_scores:  Dictionary[String, int] = {}
@export var music_volume: float = .5
@export var ambience_volume: float = .5
@export var sfx_volume: float = .5
@export var achievements: Dictionary[String, int]
