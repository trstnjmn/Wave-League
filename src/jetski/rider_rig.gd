class_name RiderRig
extends RefCounted
## Prozedurales Skeleton-Rig fuer die statischen Rider-Modelle (Delfin, Jetski, Hai).
##
## Gleiches Muster wie AnimalRig: Die .glb-Dateien bleiben unangetastet. Bone-
## Gewichte werden aus der vorhandenen Geometrie abgeleitet - Rumpf unten,
## Fahrer oben - und daraus ein skinned ArrayMesh plus Skeleton3D erzeugt.
## Animiert wird ausschliesslich der Fahrer-Oberkoerper (Neigung des Kopfes);
## Fahrzeug und Schwanz bleiben immer in Ruhelage. Die Pose laeuft
## ausschliesslich ueber die gemeinsame Simulations-Uhr: animate() bekommt
## eine Phase, nie Wall-Time, damit pausierte matches eingefroren bleiben.

const HULL_BONE: int = 0
const RIDER_BONE: int = 1
## Phase = Uhrzeit * TAU * PHASE_RATE; identisch fuer Match und Vorschau.
const PHASE_RATE: float = 0.55
## Hoehe des Fahrer-Pivots relativ zur Mesh-Hoehe (0 = Boden, 1 = Kopf).
const RIDER_PIVOT_T: float = 0.52
## Gewichtsband Fahrer: weich von unten nach oben eingeblendet; unterhalb
## bleibt das Fahrzeug starr, damit Deck/Rumpf sich nie verformen.
const RIDER_WEIGHT_LOW: float = 0.55
const RIDER_WEIGHT_HIGH: float = 0.75

var skeleton: Skeleton3D
var mesh_instance: MeshInstance3D


## Riggt [param target] (die MeshInstance eines Rider-GLB) mit einem
## Skeleton3D aus zwei Knochen (Hull, Rider).
static func create(target: MeshInstance3D) -> RiderRig:
	var rig: RiderRig = RiderRig.new()
	rig.mesh_instance = target
	if target == null or target.mesh == null:
		return rig
	var source: Mesh = target.mesh
	var arrays: Array = []
	if source is ArrayMesh:
		arrays = (source as ArrayMesh).surface_get_arrays(0).duplicate(true)
	else:
		arrays.resize(Mesh.ARRAY_MAX)
		arrays[Mesh.ARRAY_VERTEX] = source.get_faces()
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX] as PackedVector3Array
	if vertices.is_empty():
		return rig
	var bounds: AABB = source.get_aabb()
	var inv_y: float = 1.0 / maxf(bounds.size.y, 0.001)
	# Vier Knochenproben pro Vertex (Engine-Fixpunkt); benutzt sind nur
	# Hull und Rider, die beiden uebrigen Slots bleiben Dummy mit Gewicht
	# 0 - so gibt es keine Bone-Indizes ausserhalb des Skeletons.
	var bones: PackedInt32Array = PackedInt32Array()
	var weights: PackedFloat32Array = PackedFloat32Array()
	bones.resize(vertices.size() * 4)
	weights.resize(vertices.size() * 4)
	for index: int in range(vertices.size()):
		var point: Vector3 = vertices[index]
		var ty: float = clampf((point.y - bounds.position.y) * inv_y, 0.0, 1.0)
		var rider_weight: float = smoothstep(RIDER_WEIGHT_LOW, RIDER_WEIGHT_HIGH, ty)
		var offset: int = index * 4
		bones[offset] = HULL_BONE
		weights[offset] = 1.0 - rider_weight
		bones[offset + 1] = RIDER_BONE
		weights[offset + 1] = rider_weight
		bones[offset + 2] = HULL_BONE
		weights[offset + 2] = 0.0
		bones[offset + 3] = HULL_BONE
		weights[offset + 3] = 0.0
	arrays[Mesh.ARRAY_BONES] = bones
	arrays[Mesh.ARRAY_WEIGHTS] = weights
	var skinned: ArrayMesh = ArrayMesh.new()
	skinned.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	if source is ArrayMesh:
		var material: Material = (source as ArrayMesh).surface_get_material(0)
		if material != null:
			skinned.surface_set_material(0, material)
	target.mesh = skinned
	var parent: Node = target.get_parent()
	if parent == null:
		return rig
	var skeleton: Skeleton3D = Skeleton3D.new()
	skeleton.name = "RiderSkeleton"
	parent.add_child(skeleton)
	skeleton.add_bone("Hull")
	skeleton.set_bone_rest(HULL_BONE, Transform3D.IDENTITY)
	var center: Vector3 = bounds.get_center()
	var rider_pivot: Vector3 = Vector3(
		center.x, bounds.position.y + bounds.size.y * RIDER_PIVOT_T, center.z
	)
	skeleton.add_bone("Rider")
	skeleton.set_bone_rest(RIDER_BONE, Transform3D(Basis.IDENTITY, rider_pivot))
	skeleton.set_bone_parent(RIDER_BONE, HULL_BONE)
	target.skeleton = target.get_path_to(skeleton)
	rig.skeleton = skeleton
	return rig


## Neigt den Fahrer-Oberkoerper aus [param phase] (Uhrgetrieben!), Lenkung
## und Gewichtsverlagerung; Fahrzeug und Schwanz bleiben unangetastet.
## [param steer] und [param lean] liegen in [-1, 1].
##
## Das Modell haengt im Match mit YAW=PI unter dem Visual-Root, deshalb
## erscheinen Bone-Rotationen in Welt-Raeumen mit umgekehrtem Vorzeichen:
## Die Zeichen hier folgen dem gespiegelten Vorzeichen des prozeduralen
## Rider-Pivots, damit die Neigung visuell in die richtige Richtung zeigt.
func animate(phase: float, steer: float, lean: float) -> void:
	if skeleton == null:
		return
	var steer_clamped: float = clampf(steer, -1.0, 1.0)
	var lean_clamped: float = clampf(lean, -1.0, 1.0)
	# Vorueberbeugung bei Vorwaerts-Beschleunigung, Roll in die Kurve,
	# dezente Idle-Atmung als einziger uhrgetriebener Anteil.
	var rider_pitch: float = -lean_clamped * 0.28 + sin(phase) * 0.02
	var rider_roll: float = steer_clamped * 0.22
	skeleton.set_bone_pose_rotation(
		RIDER_BONE, Quaternion(Basis.from_euler(Vector3(rider_pitch, 0.0, rider_roll)))
	)