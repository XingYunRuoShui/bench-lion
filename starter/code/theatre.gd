extends "res://code/ink.gd"
# Asset viewer for the challenge. There is no game logic in this scene.
var index=0
var vertical=false
func _draw():
	buttons.clear()
	fill(rect(0,0,1440,900),Color("0c3835"))
	scroll_box(rect(54,54,1332,792))
	tag("gallery",Vector2(236,134),54,RED)
	tag("gallery6",Vector2(1062,138),28,JADE)
	tag("gallery1",Vector2(515,203),24,WOOD)
	for j in range(40):
		var p=Vector2(159+(j%8)*105,275+floori(j/8.)*96)
		fill(Rect2(p-Vector2(46,44),Vector2(92,88)),JADE if index==j else Color("d7b779"),DARK if j==index else WOOD,3)
		symbol(j,p,92)
		buttons.append({"box":Rect2(p-Vector2(46,44),Vector2(92,88)),"key":"pick"+str(j)})
	tag("gallery2",Vector2(515,746),23,DARK)
	tag("gallery3",Vector2(515,795),21,WOOD)
	fill(rect(982,220,338,386),DARK,WOOD,3)
	symbol(10,Vector2(1151,414),330,PI/2 if vertical else 0)
	symbol(index,Vector2(1151,412),143 if index!=10 else 204,.04*sin(seconds*3))
	digits("%02d"%index,Vector2(1151,273),29,GOLD)
	button("L","left",rect(981,644,157,59),"green",25)
	button("R","right",rect(1163,644,157,59),"green",25)
	button("S","spin",rect(981,730,341,59),"red",27)
func handle(id):
	if id=="L":index=posmod(index-1,40)
	if id=="R":index=posmod(index+1,40)
	if id=="S":vertical=not vertical
	if id.begins_with("pick"):index=int(id.trim_prefix("pick"))
	queue_redraw()
func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		handle({KEY_LEFT:"L",KEY_RIGHT:"R",KEY_SPACE:"S"}.get(event.keycode,""))
	if event is InputEventMouseMotion:pointer=event.position
	if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:handle(command_at(event.position))
func _process(dt):
	seconds+=dt;queue_redraw()
