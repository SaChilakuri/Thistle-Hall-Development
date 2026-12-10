extends Node2D

var choices_dict = GameManager.important_choices
const JOURNAL = preload("uid://cndkumqu0y6mu")
const PUZZLE_MANAGER = preload("uid://dt3qty3p6wc37")
const THANK_YOU = preload("uid://dmpnfcdqlvngp")
@onready var tyforplaying: Label = $tyforplaying

# timeline_manager.gd Descrption:
# This script will run the Dialogic.start methods for the game
# (AT LEAST FOR FIRST PLAYTEST, FUTURE WHO KNOWS)

# Called when the node enters the scene tree for the first time.

# TIMELINE CHAINS GUIDE:
# The key is a string that represents the current timeline and is always 3 alphabetic characters, and the value is an array of
# the timelines that will be played in order for that timeline chain.
var timeline_chains = {
	'aaa' : ["res://timelines/day_one/exposition_puzzle_tutorial.dtl", "res://timelines/day_one/after_puzzle_tutorial_complete.dtl", "res://timelines/day_one/MinervaFirstMeeting.dtl", 
		"res://timelines/day_one/SilasFirstMeeting.dtl", "res://timelines/day_one/big_fight_day_1.dtl"], # COMPLETE
	# SPLIT ONE - Kicking Fo'Shi out or not
	'aaB' : ["res://timelines/day_one/foshi_talk_end1.dtl","res://timelines/day_two/day_two_beginning_group_convo_silas_gone.dtl","res://timelines/day_two/day_two_minerva_post_group_silas_gone.dtl","res://timelines/day_two/day_two_journal_reminder.dtl","res://timelines/day_two/puzzle-glue-timeline.dtl","res://timelines/day_two/day_two_pre_departure_foshi.dtl","res://timelines/day_two/day_two_minerva_rain_midday_silas_gone.dtl","res://timelines/day_two/day_two_nathan_welcome.dtl"], # COMPLETE
	'aaC' : ["res://timelines/day_one/silas_talk_end1.dtl","res://timelines/day_two/day_two_beginning_group_convo_foshi_gone.dtl","res://timelines/day_two/day_two_minerva_post_group_foshi_gone.dtl","res://timelines/day_two/day_two_journal_reminder.dtl","res://timelines/day_two/puzzle-glue-timeline.dtl","res://timelines/day_two/day_two_silas_post_group.dtl","res://timelines/day_two/day_two_minerva_rain_midday_foshi_gone.dtl","res://timelines/day_two/day_two_nathan_welcome.dtl"], # COMPLETE
	# SPLIT 2,3 - Let Minerva Leave, Let Nathan in or turn him away
	'BMN':["res://timelines/day_two/day_two_minerva_and_nathan_first_meeting.dtl", "res://timelines/day_two/two_gets_back/day_two_silas_back_again_end.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_one.dtl","res://timelines/day_two/day_two_foshi_after_group_silas_gone.dtl",],
	'BMG':["res://timelines/day_two/two_gets_back/day_two_silas_back_again_end_no_nathan.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_one.dtl","res://timelines/day_two/day_two_foshi_after_group_silas_gone.dtl",],
	'BGN':["res://timelines/day_two/day_two_nathan_garden.dtl","res://timelines/day_two/two_gets_back/day_two_silas_back_again_end_no_minerva.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_one.dtl","res://timelines/day_two/day_two_foshi_after_group_silas_gone.dtl",], #GAME ENDS IF DONT DRINK W/ FOSHI, GO TO MIDNIGHT DRINKING IF DO
	'BGG':["res://timelines/day_two/two_gets_back/day_two_silas_back_again_end_no_minerva_no_nathan.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_one.dtl","res://timelines/day_two/day_two_foshi_after_group_silas_gone.dtl",],
	'CMN':["res://timelines/day_two/day_two_minerva_and_nathan_first_meeting.dtl","res://timelines/day_two/two_gets_back/day_two_foshi_back_again_end.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_two.dtl","res://timelines/day_two/day_two_foshi_after_group_foshi_gone.dtl"],
	'CMG':["res://timelines/day_two/two_gets_back/day_two_foshi_back_again_end_no_nathan.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_two.dtl","res://timelines/day_two/day_two_foshi_after_group_foshi_gone.dtl"],
	'CGN':["res://timelines/day_two/day_two_nathan_garden.dtl","res://timelines/day_two/two_gets_back/day_two_foshi_back_again_end_no_minerva.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_two.dtl","res://timelines/day_two/day_two_foshi_after_group_foshi_gone.dtl"],
	'CGG':["res://timelines/day_two/two_gets_back/day_two_foshi_back_again_end_no_nathan_minerva.dtl","res://timelines/day_two/day_two_minerva_after_monster_encounter.dtl","res://timelines/day_two/day_two_silas_back_is_number_two.dtl","res://timelines/day_two/day_two_foshi_after_group_foshi_gone.dtl"],
	'MLD' : ["res://timelines/day_two/day_two_moonlight_drinking.dtl"],
}

func _ready() -> void:
	$ColorRect/transition_timer.start()
	if OS.has_feature("web"):
		Dialogic.dialog_ending_timeline.process()
		var ending_clear_event: DialogicClearEvent = Dialogic.dialog_ending_timeline.events[0]
		ending_clear_event.time = 0.0
	Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_timeline_ended():
	if GameManager.journal_after_timeline == true:
		_journal_time()
	elif GameManager.puzzle_after_timeline == true:
		_puzzle_time()
	elif GameManager.end_game == true:
		get_tree().change_scene_to_file(THANK_YOU.resource_path)
	else:
		if GameManager.new_timeline:
			GameManager.new_timeline = false
			GameManager.timeline_count = 0
		elif GameManager.timeline_count != timeline_chains[GameManager.current_timeline].size() - 1:
			GameManager.timeline_count += 1
		print('TIMELINE MANAGER COUNT')
		print(GameManager.current_timeline)
		print(GameManager.timeline_count)
		_start_timeline(timeline_chains[GameManager.current_timeline][GameManager.timeline_count])

func _journal_time():
	#Starts up the journal
	print('journal start works')
	var journal = JOURNAL.instantiate()
	add_child(journal)
	journal.connect("all_memories_learnt", _on_journal_finished.bind(journal))
	journal.global_position = Vector2(-550, -300)

func _puzzle_time():
	#Starts up the puzzle
	var puzzle = PUZZLE_MANAGER.instantiate()
	GameManager.puzzle_after_timeline = false
	puzzle.connect("puzzles_solved",_on_puzzle_finished.bind(puzzle))
	puzzle.connect("puzzles_failed",_on_puzzle_failed.bind(puzzle))
	add_child(puzzle)

func _start_timeline(timeline: String) -> void:
	if Dialogic.Styles.has_active_layout_node():
		Dialogic.Styles.get_layout_node().show()
		Dialogic.call_deferred("start_timeline", timeline)
	else:
		Dialogic.call_deferred("start", timeline)

func _on_journal_finished(journal):
	if GameManager.clear_journal:
		GameManager.learnt_mem_codes_today.clear()
	GameManager.journal_after_timeline = false
	journal.queue_free()
	print("TIMELINE COUNT AFTER JOURNAL:")
	print(GameManager.timeline_count)
	_on_timeline_ended()

func _on_puzzle_finished(puzzle: Node2D):
	print('_on_puzzle_finished')
	if GameManager.tutorial_puzzle:
		GameManager.tutorial_puzzle = false
		GameManager.timeline_count = 0
	await puzzle.tree_exited
	_on_timeline_ended()

func _on_puzzle_failed(puzzle: Node2D):
	print('failed puzzle :(')
	await puzzle.tree_exited
	if GameManager.tutorial_puzzle:
		_start_timeline("res://timelines/day_one/FailedPuzzleTutorial.dtl")
	else:
		_on_timeline_ended()


func _on_transition_timer_timeout() -> void:
	_start_timeline(timeline_chains[GameManager.current_timeline][GameManager.timeline_count])
