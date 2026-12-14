extends Node2D
@onready var timer: Timer = $Timer
@onready var grace: Timer = $grace
@onready var deathtimer: Timer = $deathtimer
@onready var mask_logic: Node = $"../mask_logic"
@onready var stage_areas: Node = $"../stage_areas"
@onready var parry: Node = $"../PARRY"
@onready var cd: Timer = $cd
@onready var parry_time: Timer = $parry_time
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var piratesprites: AnimatedSprite2D = $piratesprites
@onready var death_anim: AnimationPlayer = $death_anim
@onready var pirated_jscr: AnimatedSprite2D = $"../CanvasModulate/ui/jumpscares/Pirated_jscr"
@onready var yarg: AudioStreamPlayer2D = $yarg
@onready var har_har: AudioStreamPlayer2D = $"har har"
@onready var static_justromanticthewaythingsused_to_beeeeee: AudioStreamPlayer2D = $"static_justromanticthewaythingsused to beeeeee"
@onready var oh: AudioStreamPlayer2D = $OH


var started:bool = false
var killed:bool = false
var parried:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(attack)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		oh.play()
		pirated_jscr.animation = "damn ye landlubber"
		sorry_guys_mb.visible = true
		parry.parry_cd.stop()
		parry.cd = false
		parried = true
		parry_time.stop()
		Globals.hitstop_short()
		await parry.parryin.timeout
		parry_time.timeout.emit()
	if !killed:
		if !deathtimer.is_stopped() and !mask_logic.mask_on and stage_areas.room == 2:
			deathtimer.stop()
			deathtimer.timeout.emit()
			winner()
	if Globals.current_hour >= 4 and !started:
		started = true
		timer.start()
func attack():
	var attack_chance = randi_range(1,3)
	if attack_chance == 1:
		var random = randi_range(1,2)
		if random == 1:
			yarg.play()
		if random == 2:
			har_har.play()
		piratesprites.play("appear")
		piratesprites.visible = true
		grace.start()
		await grace.timeout
		static_justromanticthewaythingsused_to_beeeeee.play()
		deathtimer.start()
		await deathtimer.timeout
		static_justromanticthewaythingsused_to_beeeeee.stop()
		if !killed:
			piratesprites.play_backwards("appear")
			await piratesprites.animation_finished
			piratesprites.visible = false
			timer.start()
	else:
		timer.start()

func winner():
	piratesprites.visible = false
	killed = true
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		if Globals.parry_amount <= 0:
			death_anim.play("killing")
			pirated_jscr.play("boutta_kill_ye")
			parry_time.start()
		elif Globals.parry_amount == 1:
			parry_time.start(0.7)
			death_anim.play("killing", -1, 1.0 / 0.7)
			pirated_jscr.play("boutta_kill_ye", 1.3)
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			death_anim.play("killing", -1, 1.0 / 0.5)
			pirated_jscr.play("boutta_kill_ye", 1.5)
		elif Globals.parry_amount >= 3:
			parry_time.start(0.3)
			death_anim.play("killing", -1, 1.0 / 0.3)
			pirated_jscr.play("boutta_kill_ye", 1.7)
		pirated_jscr.visible = true
		pirated_jscr.modulate.a = 1
		print(parry_time.time_left)
		await parry_time.timeout
		if parried:
			sorry_guys_mb.visible = false
			Globals.parry_amount += 1
			pirated_jscr.animation = "im outtta here"
			death_anim.play("bye bye")
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			pirated_jscr.position.y = 837.0
			timer.start()
			killed = false
		elif !parried:
			pirated_jscr.play("yar har har har")
			await pirated_jscr.animation_finished
			killed = false
			pirated_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		timer.start()
