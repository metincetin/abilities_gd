@abstract
extends Resource
class_name Ability

var owner: AbilityComponent


func get_allow_multiple_application() -> bool:
	return false


# Cooldown duration for this ability to be casted again
@abstract func get_cooldown() -> float

var _template: Ability

# Represents the resource that this ability is instantiated from
func get_template() -> Ability:
	return _template

func is_template() -> bool:
	return !is_instance_valid(_template)


var _payload: Variant


func get_payload() -> Variant:
	return _payload

func set_payload(value: Variant):
	_payload = value


func instantiate(owner: AbilityComponent) -> Ability:
	var inst = duplicate()
	inst.owner = owner
	inst._template = self
	return inst

# Returns true if ability is valid to be activated
func can_be_activated() -> bool:
	return owner.get_cooldown_remaining(self) <= 0

# Activate this ability
func activate():
	_on_activated()


# Deactivate this ability and remove from its owner adding cooldown
func end():
	assert(!is_template(), "Attempted to end a template ability. This is not allowed")
	owner.remove_ability(self)
	register_cooldown()
	_on_ended()


# Register cooldown to its owner, so it cannot be activated again until the cooldown is complete
func register_cooldown():
	if get_cooldown() > 0:
		owner.add_cooldown(get_template(), get_cooldown())

func process():
	_on_process()


# Called when this ability is activated. Implement your ability behaviour here
@abstract func _on_activated()
# Called every frame after this ability is activated. Implement your ability's update behaviour here
@abstract func _on_process()
# Called when this ability ends. Revert your ability behaviour here
@abstract func _on_ended()

