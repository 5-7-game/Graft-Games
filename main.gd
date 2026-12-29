extends Node2D

var in_fight: bool = false

@onready var knight = $SubViewportContainer/SubViewport/knight

@onready var graftery = $SubViewportContainer/SubViewport/graftery

func _ready() -> void:
	if not in_fight:
		knight.global_position = graftery.player_pos
