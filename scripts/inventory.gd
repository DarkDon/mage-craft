extends Control
@onready var slots: GridContainer = $slots
@export var slot_scene : PackedScene

func _ready() -> void:
	self.visible = false
	Inventory.item_added.connect(update_ui)
	Inventory.item_removed.connect(update_ui)
	update_ui()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		self.visible = !self.visible

func update_ui():
	for slot in slots.get_children():
		slot.queue_free()
	
	for i in Inventory.max_slots:
		var slot = slot_scene.instantiate()
		slots.add_child(slot)
		slot.slot_index = i
		slot.set_item(Inventory.items[i])
