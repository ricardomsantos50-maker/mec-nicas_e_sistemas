global.game_data =
{
	room_data: {}
}
function save_game()
{
	save_room()
	
	var _string = json_stringify(global.game_data)
	
	var _buffer = buffer_create(string_byte_length(_string)+1,buffer_fixed,1);
	buffer_write(_buffer, buffer_string, _string)
	buffer_save(_buffer, "save.txt")
	buffer_delete(_buffer);
}

function save_room()
{
	var _array = [];
		with(obj_jogo)
		{
			var estrutura = 
			{
				objeto: object_get_name(object_index),
				max_pontos:global.max_pontos,
				x:x,
				y:y,
				image_index: image_index
			}
		
			array_push(_array, estrutura)
		};
	struct_set(global.game_data.room_data, room_get_name(room),_array)
}

function load_game()
{
	if(file_exists("save.txt"))
	{
		var _buffer = buffer_load("save.txt")
		
		var _json = buffer_read(_buffer, buffer_string)
		
		buffer_delete(_buffer)
		
		global.game_data = json_parse(_json)
		
		load_room();
		

	}
}

function load_room()
{
	var _array = struct_get(global.game_data.room_data, room_get_name(room))
	
	if(_array != undefined)
	{
		instance_destroy(obj_jogo);
		
		for(var i = 0; i < array_length(_array); i++)
		{
			var _estrutura = _array[i];
			instance_create_layer(_estrutura.x,_estrutura.y,"Instances",asset_get_index(_estrutura.objeto),_estrutura)
		}
	}
}