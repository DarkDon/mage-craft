extends Panel

@onready var icon_holder: TextureRect = $icon_holder
@onready var amount_label: Label = $amount_label

var item : ItemData = null
var slot_index : int = 0

func set_item(new_item : ItemData) -> void:
	item = new_item
	if item:
		icon_holder.texture = item.icon
		amount_label.text = str(item.amount)
	else:
		icon_holder.texture = null
		amount_label.text = ""

func _get_drag_data(at_position: Vector2) -> Variant:
	if item == null:
		return null
	var preview = TextureRect.new()
	preview.texture = item.icon
	preview.size = Vector2(12,12)
	preview.position = Vector2(-6,-6)
	preview.modulate = Color(Color.WHITE,0.5)
	var control = Control.new()
	control.add_child(preview)
	set_drag_preview(control)
	return {"item":item, "from_index": slot_index}

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.has("item")

func _drop_data(at_position: Vector2, data: Variant) -> void:
	var from_index = data["from_index"]
	Inventory.swap_items(from_index,slot_index)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if item != null:
				Inventory.split_item(slot_index)
