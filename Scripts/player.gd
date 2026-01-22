extends CharacterBody2D

# DEBUG VARS
@export var SttDebug : Label

# VARIABLES
@export var anim : AnimatedSprite2D
var WalkSPD = 50
var JumpSPD = -150
const grav = 10

func _ready():
	var tween = create_tween()
	tween.tween_property(anim, "modulate", Color.RED, 1.0)
	tween.tween_property(anim, "scale", Vector2(), 1.0)
	

enum STATES {
	FLOOR,
	JUMP,
	FALL,
	DIVE
}

var curry = STATES.FLOOR

# FUNCTIONS

func Move():
	var dir = Input.get_axis("Left","Right")
	velocity.x = dir * WalkSPD
	
	if velocity.x == 0:
		anim.play("Idle")
	else:
		anim.play("Run",2)
		
	if dir == -1:
		anim.flip_h = true
	elif dir == 1:
		anim.flip_h = false
	 
		
		
	
func AppGrav():
	velocity.y += grav

func _physics_process(_delta: float) -> void:
	
	match curry:
		
		STATES.FLOOR:
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			if velocity.x == 0:
				anim.play("Idle")
			else:
				anim.play("Run",2)
				
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
					
			if Input.is_action_just_pressed("Jump"):
				troca(STATES.JUMP)
			
			elif !self.is_on_floor():
				troca(STATES.FALL)
				
		STATES.JUMP:
			AppGrav()
			
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
			
			if Input.is_action_just_pressed("Dive"):
				troca(STATES.DIVE)
			
			elif Input.is_action_just_released("Jump") or velocity.y >= 0:
				velocity.y = 0
				troca(STATES.FALL)
			
		
		STATES.FALL:
			AppGrav()
			
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
			
			if Input.is_action_just_pressed("Dive"):
				troca(STATES.DIVE)
				
			if self.is_on_floor():
				troca(STATES.FLOOR)
			
		STATES.DIVE:
			AppGrav()
			if self.is_on_floor():
				troca(STATES.FLOOR)
			
	SttDebug.text = str(curry)
	move_and_slide()

func troca(prox : STATES):
	curry = prox
	
	match curry:
		
		STATES.FLOOR:
			pass
			
		STATES.JUMP:
			anim.play("Jump")
			velocity.y = JumpSPD
			
		STATES.FALL:
			anim.play("Fall")
			
		STATES.DIVE:
			var _dir
			if anim.flip_h:
				_dir = -1
			else:
				_dir = 1
			velocity.y = JumpSPD * 0.4
			velocity.x = WalkSPD * 1.7 * _dir
		
