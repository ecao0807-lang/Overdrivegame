/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 05E78BEE
/// @DnDArgument : "var" "x_speed"
x_speed = 0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 6210D5B1
/// @DnDArgument : "expr" "0.1"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "y_speed"
y_speed += 0.1;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 081FCF9A
/// @DnDArgument : "key" "vk_right"
var l081FCF9A_0;l081FCF9A_0 = keyboard_check(vk_right);if (l081FCF9A_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7C6A0EB9
	/// @DnDParent : 081FCF9A
	/// @DnDArgument : "expr" "walk_speed"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "x_speed"
	x_speed += walk_speed;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 6E6A64D9
	/// @DnDParent : 081FCF9A
	/// @DnDArgument : "expr" "-1"
	/// @DnDArgument : "var" "image_xscale"
	image_xscale = -1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 01D06A48
/// @DnDArgument : "key" "vk_left"
var l01D06A48_0;l01D06A48_0 = keyboard_check(vk_left);if (l01D06A48_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 0CFE70D5
	/// @DnDParent : 01D06A48
	/// @DnDArgument : "expr" "-walk_speed"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "x_speed"
	x_speed += -walk_speed;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 61B29633
	/// @DnDParent : 01D06A48
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "var" "image_xscale"
	image_xscale = 1;}

/// @DnDAction : YoYo Games.Collisions.If_Object_At
/// @DnDVersion : 1.1
/// @DnDHash : 1862B0D1
/// @DnDArgument : "x" "x"
/// @DnDArgument : "y" "y+1"
/// @DnDArgument : "object" "oPlatform"
/// @DnDSaveInfo : "object" "oPlatform"
var l1862B0D1_0 = instance_place(x, y+1, [oPlatform]);if ((l1862B0D1_0 > 0)){	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 4767C46B
	/// @DnDParent : 1862B0D1
	/// @DnDArgument : "key" "vk_up"
	var l4767C46B_0;l4767C46B_0 = keyboard_check_pressed(vk_up);if (l4767C46B_0){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 383E63E4
		/// @DnDParent : 4767C46B
		/// @DnDArgument : "expr" "-3"
		/// @DnDArgument : "var" "y_speed"
		y_speed = -3;}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 7DBE5DAD
	/// @DnDParent : 1862B0D1
	else{	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 22158B1A
		/// @DnDParent : 7DBE5DAD
		/// @DnDArgument : "var" "y_speed"
		y_speed = 0;}}

/// @DnDAction : YoYo Games.Collisions.If_Object_At
/// @DnDVersion : 1.1
/// @DnDHash : 44CBE3FF
/// @DnDArgument : "x" "x"
/// @DnDArgument : "y" "y"
/// @DnDArgument : "object" "oOrb"
/// @DnDSaveInfo : "object" "oOrb"
var l44CBE3FF_0 = instance_place(x, y, [oOrb]);if ((l44CBE3FF_0 > 0)){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 0E170518
	/// @DnDParent : 44CBE3FF
	/// @DnDArgument : "expr" "-3"
	/// @DnDArgument : "var" "y_speed"
	y_speed = -3;}

/// @DnDAction : YoYo Games.Movement.move_and_collide
/// @DnDVersion : 1
/// @DnDHash : 7BE9CB0D
/// @DnDArgument : "xvel" "x_speed"
/// @DnDArgument : "yvel" "y_speed"
/// @DnDArgument : "object" "oSolid"
/// @DnDSaveInfo : "object" "oSolid"
move_and_collide(x_speed, y_speed, [oSolid],4,0,0,-1,-1);

/// @DnDAction : YoYo Games.Collisions.If_Object_At
/// @DnDVersion : 1.1
/// @DnDHash : 3BD850ED
/// @DnDArgument : "x" "x"
/// @DnDArgument : "y" "y"
/// @DnDArgument : "object" "oSpikes"
/// @DnDSaveInfo : "object" "oSpikes"
var l3BD850ED_0 = instance_place(x, y, [oSpikes]);if ((l3BD850ED_0 > 0)){	/// @DnDAction : YoYo Games.Rooms.Restart_Room
	/// @DnDVersion : 1
	/// @DnDHash : 2C9E6085
	/// @DnDParent : 3BD850ED
	room_restart();}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 11C31831
/// @DnDArgument : "expr" "y > room_height or y < 0 or x > room_width or x < 0"
if(y > room_height or y < 0 or x > room_width or x < 0){	/// @DnDAction : YoYo Games.Rooms.Restart_Room
	/// @DnDVersion : 1
	/// @DnDHash : 0E7D1181
	/// @DnDParent : 11C31831
	room_restart();}

/// @DnDAction : YoYo Games.Collisions.If_Object_At
/// @DnDVersion : 1.1
/// @DnDHash : 26725AEC
/// @DnDArgument : "x" "x"
/// @DnDArgument : "y" "y"
/// @DnDArgument : "object" "oFlag"
/// @DnDSaveInfo : "object" "oFlag"
var l26725AEC_0 = instance_place(x, y, [oFlag]);if ((l26725AEC_0 > 0)){	/// @DnDAction : YoYo Games.Rooms.If_Last_Room
	/// @DnDVersion : 1
	/// @DnDHash : 3BC97C79
	/// @DnDParent : 26725AEC
	if(room == room_last){	/// @DnDAction : YoYo Games.Miscellaneous.Debug_Show_Message
		/// @DnDVersion : 1
		/// @DnDHash : 2A2E95E5
		/// @DnDParent : 3BC97C79
		show_debug_message(string("debug message"));
	
		/// @DnDAction : YoYo Games.Instances.Set_Alarm
		/// @DnDVersion : 1
		/// @DnDHash : 5A280D4C
		/// @DnDApplyTo : {oGame}
		/// @DnDParent : 3BC97C79
		/// @DnDArgument : "steps" "1"
		with(oGame) {
		alarm_set(0, 1);
		
		}}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 6641E64A
	/// @DnDParent : 26725AEC
	else{	/// @DnDAction : YoYo Games.Rooms.Next_Room
		/// @DnDVersion : 1
		/// @DnDHash : 475B830F
		/// @DnDParent : 6641E64A
		room_goto_next();}}