extends Area2D

@onready var leticia: CharacterBody2D = $"../Leticia"
@onready var fade: AnimationPlayer = $"../CanvasLayer2/FadeOverlay/AnimationPlayer"

func _on_body_entered(body: Node2D) -> void:
	if Dialogic.VAR.NPCs.im_sorry_leticia:
		return
	
	if body.is_in_group("Player") and Dialogic.VAR.NPCs.has_met_boy:
		leticia.can_move = false
		Dialogic.timeline_ended.connect(_on_dialogue_ended, CONNECT_ONE_SHOT)
		Dialogic.start("talk_to_boy")

func _on_dialogue_ended() -> void:
	leticia.can_move = true
	
	if Dialogic.VAR.NPCs.im_sorry_leticia:
		set_deferred("monitoring", false)
