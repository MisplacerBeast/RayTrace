extends Line2D

var collision_point = Vector2(480, 270)  #Auftrittspunkt
var normal = Vector2(0, 270) #Normalvektor
var normal_unit = normal.normalized() #normalisierter Normalvektor

@export var refractive_index_top = 1.0 #oberer Brechungsindex, änderbar
@export var refractive_index_bottom = 1.458 #unterer brechungsindex, änderbar




func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass
	

func set_refractive_index_origin(point):  #Lässt Refraktion auch funktionieren, wenn der Lichtstrahl vom unteren Medium ausgeht
	if point.y < 270:
		return refractive_index_top
	else:
		return refractive_index_bottom

func set_refractive_index_target(point):
	if point.y < 270:
		return refractive_index_bottom
	else:
		return refractive_index_top

func get_angle(dot): #Winkelberechnung
	if dot*90 < 0:
		return 90 + dot*90
	else:
		return 90-90*dot

func get_positive_value(value):  #Positiver Betrag eines Wertes, zur Terminal Ausgabe
	var positive_value = sqrt(value*value)
	return positive_value
	
func get_refraction_point(point, direction): #Refraktion von links und rechts
	if point.x > 480:
		return collision_point + Vector2(-direction.x, direction.y)*1000
	else:
		return collision_point + direction*1000

	
func _input(event):
	if Input.is_action_pressed("define_origin"): #Trigger: Linker Mausclick
		clear_points() #Punkte werden entfernt damit die Linie mit jedem Click neu entsteht
		var chosen_point = event.position #Registriert Mausclick Position
		add_point(chosen_point, -1) #Fügt Maus Position zum Lichtstrahl hinzu
		add_point(collision_point, -1) #Fügt Mittelpunkt zum Lichtstrahl hinzu
		
		var ray_vector = collision_point - chosen_point
		var ray_unit = ray_vector.normalized()
		
		var dot_product = ray_unit.dot(normal_unit)
		
		
		var alpha = get_angle(dot_product)
		var incidence_angle = deg_to_rad(alpha)
		var n1 = set_refractive_index_origin(chosen_point)
		var n2 = set_refractive_index_target(chosen_point)
		
		var refraction_angle = asin((n1*sin(incidence_angle))/n2)
		var beta = rad_to_deg(refraction_angle)
		var refraction_direction = Vector2.from_angle(refraction_angle)
		
		var target_point = get_refraction_point(chosen_point, refraction_direction) 
		add_point(target_point, -1) #Fügt letzten Punkt zum Lichtstrahl hinzu
		print("Angle of Incidence: " + str(get_positive_value(alpha))) #WInkel Ausgabe
		print("Angle of Refraction: " + str(get_positive_value(beta))) #Winkel Ausgabe
		
		
