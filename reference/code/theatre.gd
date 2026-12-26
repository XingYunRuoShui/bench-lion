extends "res://code/board.gd"
const Knock=preload("res://code/knock.gd")
var sound_box=Knock.new()
var at_time=0.0
func _ready():
	sound_box.set_up(self)
	w.start(start_seed)
	queue_redraw()
func open_table(n,practice=false):
	which="game";pause=false;under=false;rehearsal=practice;tried=false
	playing=false;stop_roll=false;speed=1.;recorded="";demo_index=0;at_time=0
	if rehearsal:w.lesson()
	else:w.start(n)
	elapsed=.51
	queue_redraw()
func watch(seed_value,playlog):
	open_table(seed_value)
	recorded=playlog
	playing=true;at_time=.754
func next_ticket():
	start_seed=posmod(start_seed*3659+7219,999983)+1
func move_once(action):
	if rehearsal and (tried or action not in ["S","."]):return false
	trail_angle=w.axis;elapsed=0.
	var valid=w.command(action)
	if rehearsal and valid:tried=true
	if not fx_off:
		var key="knock"
		for ev in w.events:
			if ev.event in ["move","hit","spin","bell","block","hurt"]:key=ev.event
			if ev.event in ["win","gift","eat"]:key="bell"
		sound_box.tap(key)
	queue_redraw()
	return valid
func take():
	playing=false;stop_roll=false
func handle(id):
	if id=="":return
	if id=="home":
		pause=false;under=false;rehearsal=false;playing=false;which="front";queue_redraw();return
	if id=="help":under=true;page=0;queue_redraw();return
	if under:
		if id=="resume":under=false
		if id=="flip":page=1-page
		queue_redraw();return
	if id=="sound":
		fx_off=not fx_off
		if not fx_off:sound_box.tap("knock")
		queue_redraw();return
	if id=="test":open_table(2718,true);return
	if id=="go":open_table(start_seed);return
	if id=="watch":watch(Score.TICKET,Score.STRING);return
	if id=="new":next_ticket();queue_redraw();return
	if which=="front":return
	if id=="pause" and w.phase=="walk" and not rehearsal:pause=true;queue_redraw();return
	if id=="resume":pause=false;queue_redraw();return
	if id=="redo":open_table(w.ticket);return
	if id=="newgame":next_ticket();open_table(start_seed);return
	if pause:return
	if id=="review":
		var runlog="".join(w.record)
		watch(w.ticket,runlog);return
	if w.phase in ["win","dead"]:return
	if playing:
		if id=="give":take();queue_redraw();return
		if id=="halt":stop_roll=not stop_roll;queue_redraw();return
		if id=="tempo":speed=1. if speed>1. else 2.3;queue_redraw();return
		if id in Game.ORDERS or id in ["1","2"]:take()
	if id in Game.ORDERS or id in ["1","2"]:move_once(id)
func key_command(code):
	if under:
		if code in [KEY_RIGHT,KEY_LEFT,KEY_SPACE,KEY_D,KEY_A]:return "flip"
		if code in [KEY_ENTER,KEY_ESCAPE,KEY_H,KEY_BACKSPACE]:return "resume"
		return ""
	if code==KEY_M:return "sound"
	if which=="front":
		return {KEY_ENTER:"go",KEY_SPACE:"go",KEY_H:"help",KEY_N:"new",KEY_B:"test",KEY_F:"watch"}.get(code,"")
	if code==KEY_H:return "help"
	if pause:
		return {KEY_R:"redo",KEY_ESCAPE:"resume",KEY_P:"resume",KEY_ENTER:"resume",KEY_BACKSPACE:"home"}.get(code,"")
	if rehearsal:
		return {KEY_ESCAPE:"home",KEY_R:"test",KEY_PERIOD:".",KEY_SPACE:"S",KEY_ENTER:"go"if tried else"S",KEY_B:"test"}.get(code,"")
	if w.phase in ["win","dead"]:
		return {KEY_ESCAPE:"home",KEY_R:"redo",KEY_ENTER:"redo",KEY_V:"review",KEY_N:"newgame"}.get(code,"")
	if playing and code==KEY_ENTER:return "give"
	if code==KEY_ESCAPE and w.phase=="gift":return "home"
	if w.phase=="gift":return {KEY_1:"1",KEY_2:"2",KEY_LEFT:"1",KEY_RIGHT:"2"}.get(code,"")
	return {KEY_ESCAPE:"pause",KEY_P:"pause",KEY_RIGHT:"R",KEY_LEFT:"L",KEY_UP:"U",KEY_DOWN:"D",KEY_W:"U",KEY_A:"L",KEY_S:"D",KEY_D:"R",KEY_C:"C",KEY_SPACE:"S",KEY_PERIOD:".",KEY_KP_PERIOD:".",KEY_V:"halt" if playing else ""}.get(code,"")
func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		var id=key_command(event.keycode)
		if id!="":handle(id);get_viewport().set_input_as_handled()
	elif event is InputEventMouseMotion:
		pointer=event.position;queue_redraw()
	elif event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
		pointer=event.position
		handle(command_at(pointer))
		get_viewport().set_input_as_handled()
func advance(dt):
	seconds+=dt
	if pause or under:return
	elapsed+=dt
	if not playing or stop_roll or w.phase in ["dead","win"]:return
	at_time-=dt*speed
	if at_time>0:return
	if demo_index>=recorded.length():take();return
	var input=recorded[demo_index]
	demo_index+=1
	if not move_once(input):
		push_warning("Stopped demonstration at action "+str(demo_index));take();return
	at_time=.322
	if w.last in ["block","hurt","bell","spin","eat","dropped","pack","open"]:at_time=.516
	if w.phase=="gift":at_time=1.823
	if w.last=="arrive":at_time=.673
func _process(dt):
	advance(minf(dt,.143))
	queue_redraw()
