extends Control

var Username = ""
var Password = ""
var Created = false
var HighScore = 0  # Add high score tracking

func _ready():
	# Don't load old data - always start fresh
	# load_player_data()  # ← COMMENT THIS OUT OR REMOVE
	pass

func _on_button_login_create_account_button_down():
	# ALWAYS CREATE NEW ACCOUNT (don't check if Created)
	Username = $Username.text
	if Username == "":
		print("Please enter a username")
		return
	
	Password = $Password.text.sha256_text()
	Created = true
	
	print("Account Created!")
	print("Login success")
	
	# Save the new account and immediately go to game
	save_player_data()
	get_tree().change_scene_to_file("res://TitleScreen/menu.tscn")

# NEW FUNCTIONS TO SAVE/LOAD DATA
func save_player_data():
	var save_data = {
		"username": Username,
		"password_hash": Password,
		"high_score": HighScore,
		"created": Created
	}
	
	var file = FileAccess.open("user://player_data.save", FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))
	file.close()
	print("Player data saved!")

func load_player_data():
	if FileAccess.file_exists("user://player_data.save"):
		var file = FileAccess.open("user://player_data.save", FileAccess.READ)
		var save_data = JSON.parse_string(file.get_as_text())
		file.close()
		
		Username = save_data["username"]
		Password = save_data["password_hash"]
		HighScore = save_data["high_score"]
		Created = save_data["created"]
		
		if has_node("Login") and Created:
			$Login.text = "Login"
		print("Player data loaded! High Score: ", HighScore)

func update_high_score(new_score: int):
	if new_score > HighScore:
		HighScore = new_score
		save_player_data()  # Save immediately
		print("New high score: ", HighScore)
	else:
		print("Score ", new_score, " is lower than high score ", HighScore)
