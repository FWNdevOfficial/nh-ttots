extends RefCounted
class_name EnemyPooling

#{Declarations}-----------------------------------------------------------------
var selected : Array[CharacterInstance] = []
var rng := RandomNumberGenerator.new()
#{Call}-------------------------------------------------------------------------

#{draws}------------------------------------------------------------------------
func draw_enemies(pool: PoolResource) -> Array[CharacterInstance]:
	selected.clear()

	var weights := PackedFloat32Array()
	for entry in pool.enemies:
		weights.append(entry.weight)

	var number := draw_number(pool)
	for i in number:
		var entry := pool.enemies[rng.rand_weighted(weights)]
		var instance := CharacterInstance.new(entry.enemy)
		instance.level = rng.randi_range(entry.min_level, entry.max_level)
		selected.append(instance)

	return selected


func draw_number(pool: PoolResource) -> int:
	var weights := PackedFloat32Array([
		pool.one_enemy,
		pool.two_enemy,
		pool.three_enemy,
		pool.four_enemy,
		pool.five_enemy,
	])
	return rng.rand_weighted(weights) + 1
	
