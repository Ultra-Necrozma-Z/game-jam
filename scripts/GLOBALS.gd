extends Node

var winner:bool = false
var cambut:bool = true
var maskbut:bool = true
var is_dead:bool = false
var jumpscared:bool = false
var current_hour:int = 0
var parry_amount:int = 0
var t1:bool = false
var t2:bool = false
var t3:bool = false
var t4:bool = false
var t5:bool = false
var t6:bool = false

func hitstop_short():
	Engine.time_scale = 0
	await get_tree().create_timer(.15, true, false, true).timeout
	Engine.time_scale = 1
