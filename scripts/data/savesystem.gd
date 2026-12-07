class_name SaveSystem

const PATH : String = "user://save.tres"
## Whether or not to load the game.
const SHOULD_LOAD : bool = false

static func save_data() -> void:
	ResourceSaver.save(Game.ref.data, PATH)

static func load_data() -> void:
	if not SHOULD_LOAD:
		return
	if ResourceLoader.exists(PATH):
		Game.ref.data = load(PATH)
