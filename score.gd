extends CanvasLayer
@onready var scoreNode


func _ready():
	Global.score = 0

func addscore():
	Global.score += 1
	
func _process(delta):
	var scoreText = get_node ("Dase/Label")
	scoreText.text = str(Global.score)
