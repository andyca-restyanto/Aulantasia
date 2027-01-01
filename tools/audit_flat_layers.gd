extends SceneTree
## Melaporkan lapisan lantai (karpet, ubin, alas) yang permukaannya setinggi lapisan lain yang berbeda bahan, karena
## permukaan seperti itu berkedip saat kamera bergerak. Benda yang bergantian lewat flag boleh diabaikan.
## godot --headless --path . -s tools/audit_flat_layers.gd -- [kata] [--part=1/4]

const HIGHEST := 0.15
const SMALLEST_GAP := 0.0015
const SMALLEST_OVERLAP := 0.02


func _initialize() -> void:
	var words: PackedStringArray = []
	var part := 0
	var parts := 1
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--part="):
			part = int(argument.get_slice("=", 1).get_slice("/", 0)) - 1
			parts = int(argument.get_slice("/", 1))
		else:
			words.append(argument)
	var paths: PackedStringArray = []
	_collect("res://scenes", paths)
	var total := 0
	var count := 0
	for i: int in paths.size():
		if i % parts != part or not (words.is_empty() or Array(words).any(func(word: String) -> bool: return word in paths[i])):
			continue
		var scene := (load(paths[i]) as PackedScene).instantiate()
		if scene is Node3D:
			count += 1
			total += _check(paths[i], scene as Node3D)
		scene.free()
	print("SELESAI, scene: %d, masalah: %d" % [count, total])
	quit()


func _collect(folder: String, paths: PackedStringArray) -> void:
	for file: String in DirAccess.get_files_at(folder):
		if file.ends_with(".tscn"):
			paths.append(folder + "/" + file)
	for child: String in DirAccess.get_directories_at(folder):
		_collect(folder + "/" + child, paths)


func _check(path: String, scene: Node3D) -> int:
	var tops: Array[Dictionary] = []
	for node: Node in scene.find_children("*", "MeshInstance3D", true, false):
		var mesh := node as MeshInstance3D
		if mesh.mesh == null or not mesh.visible:
			continue
		var place := Transform3D.IDENTITY
		var step: Node = mesh
		while step != null:
			if step is Node3D:
				place = (step as Node3D).transform * place
			step = step.get_parent()
		if absf(place.basis.y.normalized().y) < 0.999:
			continue
		var box := place * mesh.get_aabb()
		if box.end.y < HIGHEST and box.end.y > -0.05 and box.size.x > 0.2 and box.size.z > 0.2:
			tops.append({"node": str(scene.get_path_to(mesh)), "box": box, "material": mesh.get_active_material(0)})
	var found := 0
	for i: int in tops.size():
		for j: int in range(i + 1, tops.size()):
			var a: AABB = tops[i].box
			var b: AABB = tops[j].box
			var gap := absf(a.end.y - b.end.y)
			var width := minf(a.end.x, b.end.x) - maxf(a.position.x, b.position.x)
			var depth := minf(a.end.z, b.end.z) - maxf(a.position.z, b.position.z)
			if tops[i].material != tops[j].material and gap < SMALLEST_GAP and width > SMALLEST_OVERLAP and depth > SMALLEST_OVERLAP:
				found += 1
				print("%s | %s %.4f | %s %.4f | %.2f x %.2f" % [
					path.trim_prefix("res://scenes/"), tops[i].node, a.end.y, tops[j].node, b.end.y, width, depth])
	return found
