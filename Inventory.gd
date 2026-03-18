extends Node

var items: Array = []
var max_slots: int = 20

signal item_added
signal item_removed
signal test

func _ready() -> void:
	items.resize(max_slots)

func add_item(item: ItemData) -> void:
	# Überprüfen ob Item bereits vorhanden ist, wenn ja stapeln
	for i in max_slots:
		if items[i] != null and items[i].name == item.name:
			items[i].amount += item.amount
			item_added.emit()
			return
	#Ansonstne leeren Slot finden:
	for i in max_slots:
		if items[i] == null:
			items[i] = item.duplicate()
			item_added.emit()
			return
			
func remove_item(index: int) -> void:
	if items[index] != null:
		items[index] = null
		item_removed.emit()

func swap_items(from: int, to: int) ->void:
	if items[from] != null and items[to] != null:
		if items[from].name == items[to].name:
			items[to].amount += items[from].amount
			items[from] = null
			item_added.emit()
			return
	
	var temp = items[from]
	items[from] = items[to]
	items[to] = temp
	item_added.emit()
	
func split_item(index: int) ->void:
	if items[index] == null or items[index].amount <= 1:
		return
	var split_amount = items[index].amount / 2
	items[index].amount -= split_amount
	
	for i in max_slots:
		if items[i] == null:
			var split_item = items[index].duplicate()
			split_item.amount = split_amount
			items[i] = split_item
			item_added.emit()
			return
