extends Node

var winner:bool = false
var cambut:bool = true
var maskbut:bool = true
var is_dead:bool = false
var jumpscared:bool = false
var current_hour:int = 0
var parry_amount:int = 0
var right_mouse:bool = false
var deaths:int = 0
var changed:bool = false
var gotitonce:bool = false

signal dookie

func hitstop_short():
	Engine.time_scale = 0
	await get_tree().create_timer(.15, true, false, true).timeout
	Engine.time_scale = 1
