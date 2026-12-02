extends Resource
class_name AchievementData

## Achievement state.
enum State {
	STATE_UNLOCKED = 0, ## An unlocked achievement.
	STATE_REVEALED = 1, ## A revealed achievement.
	STATE_HIDDEN = 2 ## A hidden achievement.
}

@export var achievement_id: String = "id" ## The achievement id.
@export var achievement_name: String = "ach_name" ## The achievement name.
@export var state: State = State.STATE_REVEALED ## The achievement state.
@export var target: int = 1 ## Target value, use 1 for standard achievements.
