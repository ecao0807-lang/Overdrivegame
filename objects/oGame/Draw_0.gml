/// @DnDAction : YoYo Games.Drawing.Draw_Value
/// @DnDVersion : 1
/// @DnDHash : 6F8050A8
/// @DnDArgument : "caption" ""Time: ""
/// @DnDArgument : "var" "global.timer"
draw_text(0, 0, string("Time: ") + string(global.timer));

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 51B55EF7
/// @DnDArgument : "expr" "variable_global_exists("best_time")"
if(variable_global_exists("best_time")){	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 64B8502F
	/// @DnDParent : 51B55EF7
	/// @DnDArgument : "y" "20"
	/// @DnDArgument : "caption" ""Best: ""
	/// @DnDArgument : "var" "global.best_time"
	draw_text(0, 20, string("Best: ") + string(global.best_time));}