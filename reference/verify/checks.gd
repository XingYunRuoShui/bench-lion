extends SceneTree
const Crypt=preload("res://code/crypt.gd")
const Play=preload("res://code/score.gd")
var done=0
var ok=0
func check_result(label,passes):
	done+=1
	if passes:ok+=1
	print("PASS "if passes else "FAIL ",label)
func room():
	var g=Crypt.new()
	g.start(77);g.clear_map()
	g.actors=[];g.buns=[];g.pos=Vector2i(7,5)
	g.stair=Vector2i(11,5);g.bell=Vector2i(9,5)
	return g
func _initialize():
	var u=Crypt.new();var v=Crypt.new()
	u.start(2718);v.start(2718)
	var same=u.board==v.board and u.actors==v.actors and u.buns==v.buns
	u.start(79)
	var different=u.board!=v.board
	var path=true
	for n in [1,2,3]:
		v.plant(n)
		path=path and v.reach(v.pos).size()==v.board.count(0) and v.fits(v.pos,v.axis,false)
	check_result("R1 seed equality, variation, three walkable floors",same and different and path)
	var w=room();w.brick(Vector2i(9,5))
	var hit_wall=not w.command("R") and w.turns==0 and w.pos==Vector2i(7,5)
	var slip=w.command("C") and w.command("R") and w.pos==Vector2i(8,5) and not w.command("C")
	var reopen=w.command("S")and w.command("C")and not w.packed and w.turns==4
	check_result("R2 wall, fold, rotate in hand, unfold",hit_wall and slip and reopen)
	w=room()
	var straight=w.spawn("rat",w.pos+Vector2i.DOWN)
	var corner=w.spawn("rat",w.pos+Vector2i(1,-1))
	w.command("S")
	var clipped=corner.hp==0 and straight.hp==1 and w.axis==Vector2i.RIGHT
	w.command("S")
	var spin=straight.hp==0 and w.axis==Vector2i.DOWN
	w=room();w.command("C")
	var near=w.spawn("rat",w.pos+Vector2i(1,-1))
	w.command("S")
	check_result("R3 sweep diagonal vs straight, occupied end, folded pivot",clipped and spin and near.hp==2)
	w=room();var rat=w.spawn("rat",w.pos+Vector2i.RIGHT*2);var old=w.pos
	w.command("R")
	check_result("R4 a bump attacks but does not advance",rat.hp==1 and w.pos==old and w.turns==1)
	u.lesson();v.lesson();u.command(".");v.command("S")
	print("One arrow   wait = ",u.life," hp, ",u.blocks," blocks   turn = ",v.life," hp, ",v.blocks," blocks")
	check_result("R5 time-locked arrow, same position, different action",u.life==6 and v.life==7 and u.blocks==0 and v.blocks==1 and u.pos==v.pos and u.turns==v.turns)
	w=room();w.pos=w.stair-Vector2i.DOWN;w.command("D")
	var locked=w.phase=="walk" and w.last=="locked"
	w.pos=Vector2i(7,5);w.command("R")
	var centre=not w.has_bell
	w.command("R");w.command("R");w.command("R")
	var offer=w.phase=="gift"and w.options.size()==2 and w.options[0]!=w.options[1]
	var choice=w.options[0]if offer else ""
	var old_turn=w.turns
	w.command("1")
	check_result("R6 bell requires center, locked gate, two gifts, no free turn",locked and centre and offer and w.gifts==[choice]and w.floor_no==2 and w.turns==old_turn)
	w.lesson();w.life=1;w.gifts=["tiger"];w.command(".")
	var ended=w.phase=="dead" and not w.command("D")
	w.start(2718)
	check_result("R7 death and clean restart",ended and w.life==7 and w.turns==0 and w.gifts.is_empty())
	w.start(Play.TICKET)
	var played=true;var drop=false
	for k in Play.STRING:
		if not w.command(k):played=false;break
		for e in w.events:
			if e.event=="fall"and e.kind=="lord"and w.bell==e.p:drop=true
	print("Run ",w.result())
	check_result("R8 recorded inputs, third-floor guardian, pickup and exit",played and drop and w.phase=="win" and w.defeats==14 and w.blocks==6 and w.bells==3 and w.turns==88 and w.scores==759)
	print(ok,"/",done," passed")
	quit(0 if done==ok else 1)
