extends SceneTree
# Original tabletop drills. Each outcome is obtained by providing exactly one normal play command.
const Theatre=preload("res://code/theatre.gd")
const Game=preload("res://code/crypt.gd")
var play
var dir
var ledger=[]
func _initialize():
	play=Theatre.new()
	play.process_mode=Node.PROCESS_MODE_DISABLED
	root.add_child(play)
	root.content_scale_size=Vector2i(1440,900)
	root.content_scale_mode=Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	dir=ProjectSettings.globalize_path("res://../proof/my_trials/")
	DirAccess.make_dir_recursive_absolute(dir)
	go.call_deferred()
func stage(i):
	play.open_table(2718);play.seconds=.691
	var w=play.w
	w.lesson()
	if i==0:return
	w.actors.clear();w.events=[]
	w.pos=Vector2i(7,5)
	if i==1:
		w.pos=Vector2i(7,4)
		w.spawn("rat",Vector2i(8,3))
		w.spawn("rat",Vector2i(6,3))
	elif i==2:
		w.brick(Vector2i(9,5),0)
		var m=w.spawn("arch",Vector2i(10,5))
		w.warn(m,"bolt",w.line(m.p,Vector2i.LEFT),Vector2i.LEFT)
	elif i==3:
		w.pos=Vector2i(7,6)
		for x in [4,5,6,8,9,10]:w.brick(Vector2i(x,5))
		w.bell=Vector2i(7,5)
		w.packed=true;w.axis=Vector2i.DOWN
	elif i==4:
		w.pos=Vector2i(7,6)
		var m=w.spawn("mask",Vector2i(7,5))
		var tiles=[]
		for x in [6,7,8]:
			for y in [4,5,6]:
				if Vector2i(x,y)!=m.p:tiles.append(Vector2i(x,y))
		w.warn(m,"slam",tiles)
	elif i==5:
		w.pos=Vector2i(6,7)
		w.life=1;w.gifts=["gild"]
		var m=w.spawn("arch",Vector2i(7,2))
		w.warn(m,"bolt",w.line(m.p,Vector2i.DOWN),Vector2i.DOWN)
	play.trail_angle=w.axis;play.elapsed=.667
func still(i,k):
	play.queue_redraw();await RenderingServer.frame_post_draw
	var img=root.get_texture().get_image()
	# Integer crop follows the seven-cell training court, including its border tiles.
	var cropped=img.get_region(Rect2i(247,126,585,660))
	cropped.save_webp(dir+"try%d%d.webp"%[i,k],true,.946)
func go():
	await process_frame
	play.pointer=Vector2(-1,-1)
	for i in range(6):
		var actions=[[".","S"],["S","U"],["S","."],["C","U"],["S","D"],["S","."]][i]
		stage(i);await still(i,0)
		var result=[]
		for j in range(2):
			stage(i)
			var action=actions[j]
			var ok=play.move_once(action)
			play.advance(.194)
			var w=play.w
			result.append({"action":action,"advanced":ok,"damage":w.scars,"hp":w.life,"blocks":w.blocks,"kills":w.defeats,"bells":w.bells,"result":w.last,"turns":w.turns})
			await still(i,j+1)
		print(i+1,"  ",result)
		ledger.append(result)
	var file=FileAccess.open(dir+"compare.json",FileAccess.WRITE);file.store_string(JSON.stringify(ledger,"  "));file.close()
	quit()
