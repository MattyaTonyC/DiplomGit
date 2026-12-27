//
pause_menu = false

//
buttons = [
	{ text:"Продолжить", func:function(){menu_ingame.pause_menu=false} },
	{ text:"Настройки", func:function(){menu_ingame.show_settings=!menu_ingame.show_settings} },
	{ text:"В меню", func:function(){transition.target=r_menu_main} },
]
buttons_step = 64

//
show_settings = false
