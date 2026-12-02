extends Node3D

func _ready() -> void:
    _create_environment()
    _create_city()

func _create_environment() -> void:
    var world := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_SKY
    environment.sky = Sky.new()
    environment.sky.sky_material = ProceduralSkyMaterial.new()
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.55, 0.62, 0.72)
    environment.ambient_light_energy = 0.7
    world.environment = environment
    add_child(world)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -32, 0)
    sun.light_energy = 1.2
    add_child(sun)

    var ground := StaticBody3D.new()
    ground.name = "Sol"
    var mesh := MeshInstance3D.new()
    var plane := BoxMesh.new()
    plane.size = Vector3(240, 1, 240)
    mesh.mesh = plane
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.18, 0.2, 0.19)
    mesh.material_override = mat
    ground.add_child(mesh)
    var collision := CollisionShape3D.new()
    var box := BoxShape3D.new()
    box.size = plane.size
    collision.shape = box
    ground.add_child(collision)
    ground.position.y = -0.5
    add_child(ground)

func _create_city() -> void:
    var rng := RandomNumberGenerator.new()
    rng.seed = 2752
    for x in range(-4, 5):
        for z in range(-4, 5):
            if abs(x) < 2 and abs(z) < 2:
                continue
            var height := rng.randf_range(5.0, 22.0)
            var building := MeshInstance3D.new()
            var box := BoxMesh.new()
            box.size = Vector3(rng.randf_range(7.0, 11.0), height, rng.randf_range(7.0, 11.0))
            building.mesh = box
            building.position = Vector3(x * 24.0, height / 2.0, z * 24.0)
            var material := StandardMaterial3D.new()
            material.albedo_color = Color.from_hsv(rng.randf_range(0.52, 0.62), 0.12, rng.randf_range(0.35, 0.65))
            building.material_override = material
            add_child(building)
            var static_body := StaticBody3D.new()
            static_body.position = building.position
            var collision := CollisionShape3D.new()
            var shape := BoxShape3D.new()
            shape.size = box.size
            collision.shape = shape
            static_body.add_child(collision)
            add_child(static_body)

    var label := Label3D.new()
    label.text = "CART3R CITY"
    label.position = Vector3(0, 7, -18)
    label.font_size = 64
    label.modulate = Color(0.9, 0.12, 0.16)
    add_child(label)
