/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 7D1259E0
/// @DnDArgument : "expr" "variable_global_exists("best_time")"
if(variable_global_exists("best_time")){	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 46A7B075
	/// @DnDParent : 7D1259E0
	/// @DnDArgument : "var" "global.timer"
	/// @DnDArgument : "op" "1"
	/// @DnDArgument : "value" "global.best_time"
	if(global.timer < global.best_time){	/// @DnDAction : YoYo Games.Common.Set_Global
		/// @DnDVersion : 1
		/// @DnDHash : 039ED561
		/// @DnDParent : 46A7B075
		/// @DnDArgument : "value" "global.timer"
		/// @DnDArgument : "var" "best_time"
		global.best_time = global.timer;}}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 6FEC8AAD
else{	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 54532D8A
	/// @DnDParent : 6FEC8AAD
	/// @DnDArgument : "value" "global.timer"
	/// @DnDArgument : "var" "best_time"
	global.best_time = global.timer;}

/// @DnDAction : YoYo Games.Rooms.Go_To_Room
/// @DnDVersion : 1
/// @DnDHash : 02A794A9
/// @DnDArgument : "room" "Room1"
/// @DnDSaveInfo : "room" "Room1"
room_goto(Room1);

/// @DnDAction : YoYo Games.Common.Set_Global
/// @DnDVersion : 1
/// @DnDHash : 1B24C059
/// @DnDArgument : "value" "global.timer"
/// @DnDArgument : "var" "best_time"
global.best_time = global.timer;

/// @DnDAction : YoYo Games.Common.Set_Global
/// @DnDVersion : 1
/// @DnDHash : 2267D90B
/// @DnDArgument : "var" "timer"
global.timer = 0;