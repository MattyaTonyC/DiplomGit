//
buttons = [
	{ text:"Новая игра", func:function(){transition.target=room_next(room)} },
	{ text:"Настройки", func:function(){menu_main.settings=true} },
	{ text:"Выход", func:function(){transition.target=r_game_end} },
]

//
settings = false
