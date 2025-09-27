extends Node3D

### Independent Orbital Elements

var semi_major_axis = 1
var eccentricity = 0.5
var inclination : float = 0
var argument_of_periapsis = 0.0
var vernal_point = Vector3(1,0,0)


### Dependent Orbital Elements

var semi_minor_axis = 0
var focal_offset = 0
var periapsis = 0
var apoapsis = 0
var semi_parameter = 0
var ascending_node = 0
var descending_node = 0


func _ready():
	_on_orbital_input()
	pass


func _on_orbital_input(semi_major_axis = 1.4, eccentricity = 0.5, inclination = 0.0, argument_of_periapsis = 0.0, vernal_point = Vector3.FORWARD):
	self.semi_major_axis = semi_major_axis
	self.eccentricity = eccentricity
	self.inclination = inclination
	self.argument_of_periapsis = argument_of_periapsis
	self.vernal_point = vernal_point
	_calculate_dependent_elements()
	draw_ellipse()



### Bezier Calculations

func draw_ellipse(num_sides_per_curve: int = 16):
	var bezier_points = _get_elliptical_bezier_points()
	$bezier1.points = _get_quadratic_bezier_segments(num_sides_per_curve, [bezier_points[0], bezier_points[1], bezier_points[2]])
	$bezier2.points = _get_quadratic_bezier_segments(num_sides_per_curve, [bezier_points[2], bezier_points[3], bezier_points[4]])
	$bezier3.points = _get_quadratic_bezier_segments(num_sides_per_curve, [bezier_points[4], bezier_points[5], bezier_points[6]])
	$bezier4.points = _get_quadratic_bezier_segments(num_sides_per_curve, [bezier_points[6], bezier_points[7], bezier_points[0]])


func _get_elliptical_bezier_points():
	return PackedVector3Array([\
		# On Point - L0
		Vector3(-focal_offset, 0, 0)                                , \
		# Off Point - O0
		Vector3(focal_offset - semi_major_axis, semi_minor_axis, 0) , \
		# On Point - L1
		Vector3(focal_offset, semi_minor_axis, 0)                   , \
		# Off Point - O1
		Vector3(semi_major_axis + focal_offset, semi_minor_axis, 0) , \
		# On Point - L2
		Vector3(semi_major_axis + focal_offset, 0, 0)               , \
		# Off Point - O2
		Vector3(focal_offset + semi_major_axis, -semi_minor_axis, 0), \
		# On Point - L3
		Vector3(focal_offset, -semi_minor_axis, 0)                  , \
		# Off Point - O3
		Vector3(focal_offset - semi_major_axis, -semi_minor_axis, 0)  \
	])


func _get_quadratic_bezier_segments(res: float, points: PackedVector3Array):
	var output = PackedVector3Array()
	for i in range(res + 1):
		output.append(_quadratic_bezier(points[0], points[1], points[2], i / res))
	return output


func _quadratic_bezier(p0: Vector3, p1: Vector3, p2: Vector3, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	
	return q0.lerp(q1, t)


func _get_cubic_bezier_segments(res: float, points: PackedVector3Array):
	var output = PackedVector3Array()
	for i in range(res+1):
		output.append(_cubic_bezier(points[0], points[1], points[2], points[3], i / res))

func _cubic_bezier(p0: Vector3, p1: Vector3, p2: Vector3, p3: Vector3, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	var q2 = p2.lerp(p3, t)
	
	var r0 = q0.lerp(q1, t)
	var r1 = q1.lerp(q2, t)
	
	return r0.lerp(r1, t)

### Orbital Element _Calculations

## fuck
func _calculate_dependent_elements():
	_calculate_semi_minor_axis()
	_calculate_focal_offset()
	_calculate_periapsis()
	_calculate_apoapsis()
	_calculate_semi_parameter()
	_determine_ascending_node()
	_determine_descending_node()


func _calculate_semi_minor_axis():
	semi_minor_axis = semi_major_axis * (1 - (eccentricity ** 2)) ** 0.5
	print(semi_minor_axis)


func _calculate_focal_offset():
	focal_offset = (semi_major_axis ** 2 - semi_minor_axis ** 2) ** 0.5
	print(focal_offset)


func _calculate_periapsis():
	periapsis = focal_offset - semi_major_axis
	print(periapsis)


func _calculate_apoapsis():
	apoapsis = focal_offset + semi_major_axis
	print(apoapsis)


func _calculate_semi_parameter():
	semi_parameter = semi_minor_axis ** 2 / semi_major_axis
	print(semi_parameter)


func _determine_ascending_node():
	pass


func _determine_descending_node():
	pass
