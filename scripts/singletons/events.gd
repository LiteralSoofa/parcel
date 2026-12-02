extends Node


@warning_ignore("unused_signal")
signal level_ended(level: PLevel)

@warning_ignore("unused_signal")
signal new_level_unlocked(pack_id: int, level_id: int)

@warning_ignore("unused_signal")
signal word_submitted(word: String)
