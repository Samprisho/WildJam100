# Some notes on the current system

- The game is basically all in scenes/game_world.tscn
- the design of the buttons and text is controlled by resources/gun_revolver_theme.tres

- Most user interface logic is at class UI
	- UI holds the layers that change depoending on game state
	- Default value shoudl be Main menu so that the game starts at main menu
	- UI state can be referenced via the "UI" node group `get_tree().get_first_node_in_group("UI")`
	
	- Game UI
		- See the Drum child inside the Game Control node
	
	- If UI elements  need to reference each other, create a new node group and have
	  that node be the only node in it  

- Level creation
	- Create a new LevelData resource and save in resources/level_data
	- Use the inspector to create the order of Enemies using EnemyData resources

- Enemy creation
	- Create new EnemyData resource and save similar to level creation
	- Make sure to create and save a new SpriteFrames resources and set it in the inspector
	
- Bullet types
	- pretty much the same as enemy and level creation
