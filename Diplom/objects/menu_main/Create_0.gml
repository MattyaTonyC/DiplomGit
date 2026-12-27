//
background_col = make_colour_rgb(10,10,10)

//
buttons = [
	{ text:"Новая игра", func:function(){transition.target=room_next(room)} },
	{ text:"Настройки", func:function(){menu_main.show_settings=!menu_main.show_settings} },
	{ text:"Выход", func:function(){transition.target=r_game_end} },
]
buttons_step = 64

//
show_settings = false
