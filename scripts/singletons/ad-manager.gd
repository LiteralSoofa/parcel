extends Node


signal reward_recieved

const REWARDED_ID = "ca-app-pub-3152360879626574/6158098249"
const INTERSTITIAL_ID = "ca-app-pub-3152360879626574/5222375778"
const INTERSTITIAL_MAX_COUNT = 4

var rewarded_ad: RewardedAd
var rewarded_callback := RewardedAdLoadCallback.new()
var reward_listener := OnUserEarnedRewardListener.new()
var rewarded_loading := false

var interstitial_ad: InterstitialAd
var interstitial_callback := InterstitialAdLoadCallback.new()
var interstitial_loading := false
var interstitial_countdown = INTERSTITIAL_MAX_COUNT



func _ready() -> void:
	MobileAds.initialize()
	rewarded_callback.on_ad_loaded = _on_rewarded_loaded
	rewarded_callback.on_ad_failed_to_load = _on_ad_failed
	reward_listener.on_user_earned_reward = _on_reward
	
	interstitial_callback.on_ad_loaded = _on_interstitial_loaded
	interstitial_callback.on_ad_failed_to_load = _on_ad_failed
	
	await get_tree().process_frame
	on_life_changed()

	Events.level_ended.connect(on_level_ended)
	LifeManager.life_changed.connect(on_life_changed)


func on_life_changed() -> void:
	if LifeManager.cur_lives < 2:
		load_rewarded()


func on_level_ended(level: PLevel) -> void:
	interstitial_countdown -= 1
	
	if interstitial_countdown == 1:
		load_interstitial()
	elif interstitial_countdown <= 0:
		interstitial_countdown = INTERSTITIAL_MAX_COUNT
		show_interstitial()


func load_interstitial():
	if interstitial_loading:
		return
	
	interstitial_loading = true
	InterstitialAdLoader.new().load(
		INTERSTITIAL_ID,
		AdRequest.new(),
		interstitial_callback
	)


func _on_interstitial_dismissed():
	Settings.unmute_sounds()


func _on_interstitial_loaded(ad: InterstitialAd):
	if interstitial_ad:
		interstitial_ad.destroy()
	
	interstitial_ad = ad
	interstitial_loading = false
	
	interstitial_ad.full_screen_content_callback.on_ad_dismissed_full_screen_content = _on_interstitial_dismissed


func load_rewarded():
	if rewarded_loading:
		return
	
	rewarded_loading = true
	RewardedAdLoader.new().load(
		REWARDED_ID,
		AdRequest.new(),
		rewarded_callback
	)


func show_rewarded():
	if rewarded_ad:
		Settings.mute_sounds()
		rewarded_ad.show(reward_listener)
	else:
		load_rewarded()


func show_interstitial():
	if interstitial_ad:
		Settings.mute_sounds()
		interstitial_ad.show()


func _on_rewarded_loaded(ad: RewardedAd):
	if rewarded_ad:
		rewarded_ad.destroy()
	
	rewarded_ad = ad
	rewarded_loading = false


func _on_ad_failed(error: LoadAdError):
	print(error)
	rewarded_loading = false


func _on_reward(_reward: RewardedItem):
	Settings.unmute_sounds()
	rewarded_ad.destroy()
	rewarded_ad = null
	reward_recieved.emit()
	load_rewarded()
