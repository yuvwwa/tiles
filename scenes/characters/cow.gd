extends CharacterBody2D

var hunger: float = 1.0
var hunger_decay: float = 0.02
var speed: int = 100
var behavior_tree: BTNode
var player: CharacterBody2D = null

func _ready():
	player = GameWorld.player
	
	var player_close_for_flee = IsClose.new()
	var low_hunger = LowHunger.new()
	
	var flee = FleeAction.new()
	var chase = ChaseAction.new()
	
	var flee_seq = BTSequence.new()
	var fseq: Array[BTNode] = [low_hunger, player_close_for_flee, flee]
	flee_seq.children = fseq
	
	var chase_seq = BTSequence.new()
	var cseq: Array[BTNode] = [player_close_for_flee, chase]
	chase_seq.children = cseq
	
	
	var root = BTSelector.new()
	var rsel: Array[BTNode] = [flee_seq, chase_seq]
	root.children = rsel
	behavior_tree = root

func _process(delta: float) -> void:
	if player:
		behavior_tree.tick(self)
	hunger -= hunger_decay * delta
	if hunger < 0:
		hunger = 0
