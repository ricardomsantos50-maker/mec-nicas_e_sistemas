estado = "parado";

vel  = 2;
velh = 0;
velv = 0;

direita	 = 0;
esquerda = 0;
cima	 = 0;
baixo	 = 0;
dir      = 270;

controles = function()
{
	direita = keyboard_check(vk_right);
	esquerda = keyboard_check(vk_left);
	cima = keyboard_check(vk_up);
	baixo = keyboard_check(vk_down);
	
	_dir = point_direction(0,0,direita - esquerda, baixo - cima)
	
	if(direita xor esquerda or baixo xor cima)
	{
		velh = lengthdir_x(vel, _dir)
		velv = lengthdir_y(vel, _dir)	
	}else
	{
		velh = 0
		velv = 0	
	}
}

maquina_de_estados = function()
{
	switch(estado)
	{
		case "parado":
			controles();
			muda_sprite();
			image_speed = 1;
			
			if(direita xor esquerda or baixo xor cima)
			{
				estado = "movendo"
			}
				switch(dir)
				{
					case 0: sprite_index = spr_tutorial_NoNe_stop_right break;
					case 90: sprite_index = spr_tutorial_NoNe_stop_up break;
					case 180: sprite_index = spr_tutorial_NoNe_stop_left break;
					case 270: sprite_index = spr_tutorial_NoNe_stop_down break;
				}
		break;
		case "movendo":
		{
			controles();
			muda_sprite();
			image_speed = 1;

			if(velh = 0 and velv = 0)
			{
				estado = "parado"
				
			}
			break;
		}
	}
}

muda_sprite = function()
{
	if(direita xor esquerda or baixo xor cima)
	{
		dir = point_direction(0,0,direita-esquerda,baixo-cima)
	}
	if(estado = "movendo")
	{
		switch(dir)
		{
			case 0: sprite_index = spr_tutorial_NoNe_right break;
			case 90: sprite_index = spr_tutorial_NoNe_up break;
			case 180: sprite_index = spr_tutorial_NoNe_left break;
			case 270: sprite_index = spr_tutorial_NoNe_down break;
		}
	}
}