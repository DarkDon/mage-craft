extends StaticBody2D
@onready var interactable: Interactable = $Interactable
@export var item_data : ItemData
@onready var icon: Sprite2D = $icon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable.on_interact.connect(_on_interact)
	if item_data:
		icon.texture = item_data.icon
	else:
		print("keine resource geladen")
		return

func _on_interact():
	if item_data:
		Inventory.add_item(item_data)
		queue_free()
	else:
		return
