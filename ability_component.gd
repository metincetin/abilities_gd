extends Node
class_name AbilityComponent

var _active_abilities: Array[Ability] = []
var _effect_stack: EffectStack = EffectStack.new()
func get_effect_stack() -> EffectStack:
	return _effect_stack


var _cooldowns: Array[Cooldown] = []

@export
var _attribute_set: AttributeSet
func get_attribute_set() -> AttributeSet:
	return _attribute_set

var _tags: TagContainer = TagContainer.new()


var _attribute_change_listeners = {}

signal effect_added
signal effect_removed


func _ready():
	_attribute_set = _attribute_set.duplicate()
	_attribute_set.initialize()


	listen_attribute_events()



func listen_attribute_events():
	for var attribute in _attributeSet:
		attribute.value_changed.connect(_on_attribute_value_changed)
