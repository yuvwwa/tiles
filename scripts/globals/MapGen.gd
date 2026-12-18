extends Node

func _empty_map (size: Vector2i) -> Array[Array]:
	var map: Array[Array] = []
	for y in size.y:
		map.append([])
		map[y].resize(size.x)
		for x in size.x:
			map[y][x]  = 0
			
	return map
	

func _random(size: Vector2i) -> Array[Array]:
	var map: Array[Array] = _empty_map(size)
	for y in size.y:
		for x in size.x:
			if randf() < 0.8:
				map[y][x] = 1
	return map


func _get_random_free_cell(map: Array[Array]) -> Vector2i:
	var free_cells: Array = _get_free_cells_biggest_area(map.duplicate_deep(1))
	
	#for y in map.size():
		#for x in map[y].size():
			#if map[y][x] == 1:
				#free_cells.append(Vector2i(x, y))
	
	if not free_cells.is_empty():
		return free_cells.pick_random()
		
	return Vector2i(-1, -1)

var neighbours: Array[Vector2i] = [
	Vector2i(-1,0), Vector2i(1,0), Vector2i(0,-1), Vector2i(0,1)
]

func _decorate(map: Array[Array], decorate_chance: float) -> Array[Array]:
	for y in range(1, map.size()-1):
		for x in range(1, map[0].size()-1):
			if map[y][x] > 0:
				var pos = Vector2i(x,y)
				var count: int = 0
				for nb in neighbours:
					var nb_pos = pos+nb
					if map[nb_pos.y][nb_pos.x] > 0:
						count += 1
				if count == neighbours.size():
					if randf() < decorate_chance:
						map[pos.y][pos.x] = 2
	return map

func _perlin(size: Vector2i) -> Array[Array]:
	var map: Array[Array] = _empty_map(size)
	var noise = FastNoiseLite.new()
	noise.frequency = 0.05
	noise.fractal_type = FastNoiseLite.FRACTAL_FBM
	noise.fractal_octaves = 3
	noise.fractal_lacunarity = 2.0
	noise.fractal_gain = 1
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	
	for x in size.x:
		for y in size.y:
			var noise_val = noise.get_noise_2d(x, y)
			if noise_val > 0:
				map[x][y] = 1
	return map

func search(map: Array[Array], lbl: int, y, x):
	map[y][x] = lbl
	for nb in neighbours:
		var ny = y + nb.y
		var nx = x + nb.x
		if ny < 0 or ny >= map.size():
			continue
		if nx < 0 or nx >= map[0].size():
			continue
		if map[ny][nx] == -1:
			search(map, lbl, ny, nx)
	
func label(map: Array[Array]):
	for x in map.size():
		for y in map[0].size():
			map[y][x] *= -1
	var lbl = 0
	for y in map.size():
		for x in map[0].size():
			if map[y][x] == -1:
				lbl += 1
				search(map, lbl, y, x)
				
func _get_free_cells_biggest_area(map: Array[Array]) -> Array[Vector2i]:
	var areas: Dictionary[int, Array] = {}
	label(map)
	for y in map.size():
		for x in map[0].size():
			if map[y][x] != 0:
				var lbl = map[y][x]
				
				var a = areas.get_or_add(lbl, [])
				a.append(Vector2i(x,y))
				
				#if not areas.has(lbl):
					#areas[lbl] = []
				#areas[lbl].append(Vector2i(x,y))
			
	var max_area_lbl = -1
	var max_area = 0
	for key in areas:
		var area = areas[key].size()
		if area > max_area:
			max_area_lbl = key
			max_area = area
	
	return areas[max_area_lbl]
