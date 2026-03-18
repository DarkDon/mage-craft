extends Area2D
class_name Interactable
@export var can_interact : bool 
@export var key_label : Label

signal on_interact

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _on_area_entered(area: Area2D):
	show_ui(true)

func _on_area_exited(area: Area2D):
	show_ui(false)

func interact():
	on_interact.emit()

func show_ui(value: bool):
	key_label.visible = value
