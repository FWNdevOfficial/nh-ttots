extends Node2D
class_name BattleCharacter

#{Signals}----------------------------------------------------------------------
signal action_finished(animation_name: StringName)

#{Declarations}-----------------------------------------------------------------
const IDLE := &"idle"
const DEATH := &"death"

@onready var sprite : AnimatedSprite2D = %Sprite

var character : CharacterInstance
var _current_action : StringName = &""
var _is_dead : bool = false

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	sprite.animation_finished.connect(_on_animation_finished)
	play_idle()

#{setup}------------------------------------------------------------------------
# À appeler après add_child().
func setup(character_instance: CharacterInstance) -> void:
	character = character_instance
	_current_action = &""
	_is_dead = false
	sprite.sprite_frames = character.definition.battle_visual
	if sprite.sprite_frames == null:
		push_warning("Aucun visuel de combat : " + character.definition.id)
		return
	play_idle()

#{animations}-------------------------------------------------------------------
func play_idle() -> void:
	if _has_animation(IDLE):
		sprite.play(IDLE)


# Joue une animation une seule fois, puis revient à "idle" (sauf "death").
# action_finished est toujours émis après un appel accepté ou impossible à jouer,
# pour qu'un "await action_finished" ne bloque pas le combat.
func play_action(animation_name: StringName) -> void:
	if _is_dead or _current_action == DEATH:
		action_finished.emit.call_deferred(animation_name)
		return

	if not _has_animation(animation_name) \
			or sprite.sprite_frames.get_animation_loop_mode(animation_name) != SpriteFrames.LOOP_NONE:
		push_warning("Animation absente ou en boucle : " + animation_name)
		action_finished.emit.call_deferred(animation_name)
		return

	# Une action interrompue est considérée comme terminée.
	if _current_action != &"":
		action_finished.emit.call_deferred(_current_action)

	_current_action = animation_name
	sprite.stop() # repart de la première image
	sprite.play(animation_name)


func _on_animation_finished() -> void:
	var finished := _current_action
	if finished == &"":
		return

	_current_action = &""
	if finished == DEATH:
		_is_dead = true
	else:
		play_idle()
	action_finished.emit(finished)


func _has_animation(animation_name: StringName) -> bool:
	return sprite.sprite_frames != null and sprite.sprite_frames.has_animation(animation_name)
