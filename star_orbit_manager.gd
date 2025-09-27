extends Node3D




func _quadratic_bezier(p0: Vector2, p1: Vector2, p2: Vector2, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	
	return q0.lerp(q1, t)


func get_quadratic_bezier_segments(res: float, points: PackedVector2Array):
	var output = PackedVector2Array()
	for i in range(res - 1):
		output.append(_quadratic_bezier(points[0], points[1], points[2], (i + 1) / res))
	return output
