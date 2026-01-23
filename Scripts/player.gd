extends CharacterBody2D

# DEBUG VARS
@export var SttDebug : Label
@export var OnWallDebug : Label

# VARIABLES
@export var anim : AnimatedSprite2D
var WalkSPD = 50
var JumpSPD = -150
const grav = 10
var tween = create_tween()
	

enum STATES {
	FLOOR,
	JUMP,
	FALL,
	DIVE,
	WALL,
	WJUMP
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
	 
		
		
	
func AppGrav(m):
	velocity.y += grav * m

func DVC(dir): # Direction Variable Correction
	if dir == -1 :
		return true
	elif dir == 1 :
		return false
		
func _physics_process(_delta: float) -> void:
	
	match curry:
		
		STATES.FLOOR:
			# Properties
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			# Animations
			if velocity.x == 0:
				anim.play("Idle")
			else:
				anim.play("Run",2)
				
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
					
			# Trocas
			
			if Input.is_action_just_pressed("Jump"):
				troca(STATES.JUMP)
			
			elif !self.is_on_floor():
				troca(STATES.FALL)
				
		STATES.JUMP:
			# Properties
			AppGrav(1)
			
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			# Animations
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
			
			# Trocas
			if Input.is_action_just_pressed("Dive"):
				troca(STATES.DIVE)
			
			elif Input.is_action_just_released("Jump") or velocity.y >= 0:
				velocity.y = 0
				troca(STATES.FALL)
			elif is_on_wall_only() and DVC(dir) == anim.flip_h:
				troca(STATES.WALL)
		
		STATES.FALL:
			# Properties
			AppGrav(1)
			
			var dir = Input.get_axis("Left","Right")
			velocity.x = dir * WalkSPD
			
			# Animationsdir
			if dir == -1:
				anim.flip_h = true
			elif dir == 1:
				anim.flip_h = false
			
			# Trocas
			if Input.is_action_just_pressed("Dive"):
				troca(STATES.DIVE)
				
			if self.is_on_floor():
				troca(STATES.FLOOR)
			elif is_on_wall_only():
				troca(STATES.WALL)
			
		STATES.DIVE:
			# Properties
			AppGrav(1)
			
			# Trocas
			if self.is_on_floor():
				troca(STATES.FLOOR)
		
		STATES.WALL:
			# Properties
			AppGrav(0.2)
			
			# Animations
			
			
			#Trocas
			if !is_on_wall_only():
				troca(STATES.FLOOR)
			elif Input.is_action_just_pressed("Jump"):
				troca(STATES.WJUMP)
			
		STATES.WJUMP:
			# Properties
			AppGrav(1)
			
			troca(STATES.FALL)
			
	# Debugs
	SttDebug.text = str(curry)
	OnWallDebug.text = str(is_on_wall_only())
	#
	
	move_and_slide()

func troca(prox : STATES):
	curry = prox
	
	match curry:
		
		STATES.FLOOR:
			pass
			
		STATES.JUMP:
			# Animations
			anim.play("Jump")
			
			# Properties
			velocity.y = JumpSPD
			
		STATES.FALL:
			# Animations
			anim.play("Fall")
			
		STATES.DIVE:
			# Animations
			var _dir
			if anim.flip_h:
				_dir = -1
			else:
				_dir = 1
			
			# Properties
			velocity.y = JumpSPD * 0.4
			velocity.x = WalkSPD * 1.9 * _dir
			
		STATES.WALL:
			# Properties
			velocity.y = 10 
			
		STATES.WJUMP:
			# Animations
			var _dir
			if anim.flip_h:
				_dir = -1
			else:
				_dir = 1
			
			# Properties
			velocity.x = -100 * _dir
			velocity.y = -150
