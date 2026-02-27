/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 54598AAA
/// @DnDArgument : "expr" "variable_global_exists("timer")"
/// @DnDArgument : "not" "1"
if(!(variable_global_exists("timer"))){	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 19477EC8
	/// @DnDParent : 54598AAA
	/// @DnDArgument : "var" "timer"
	global.timer = 0;}