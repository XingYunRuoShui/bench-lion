extends "res://code/ink.gd"
const Game=preload("res://code/crypt.gd")
const Score=preload("res://code/score.gd")
const CW=65.0
const CH=60.0
const ZERO=Vector2(52,126)
const FABRIC=[Color.WHITE,Color("f0e2ff"),Color("ffddbf")]
const MONSTERS={"rat":2,"arch":3,"mask":4,"lord":5}
var w=Game.new()
var which="front"
var elapsed=1.0
var page=0
var pause=false
var rehearsal=false
var tried=false
var playing=false
var stop_roll=false
var recorded=""
var speed=1.0
var start_seed=2718
var demo_index=0
var under=false
var trail_angle=Vector2i.RIGHT
var fx_off=true

func pin(q):
	return ZERO+Vector2((q.x+.5)*CW,(q.y+.5)*CH)

func drop(p,width,height):
	draw_set_transform(p,0.0,Vector2(width,height))
	draw_circle(Vector2.ZERO,1.0,Color(0,0,0,.24),true,-1.0,true)
	draw_set_transform(Vector2.ZERO)

func icon_on(q,i,size):
	var p=pin(q)
	drop(p+Vector2(0,17),21,7)
	var z=sin(seconds*3.45+q.x+q.y*2)
	symbol(i,p+Vector2(0,-6+z*3),size,z*.043)

func playfield():
	draw_texture(Hall,Vector2.ZERO)
	var tint=FABRIC[w.floor_no-1]
	for y in range(Game.H):
		for x in range(Game.W):
			var q=Vector2i(x,y)
			var id=w.decor(q)%8
			var p=pin(q)
			if w.ground(q):
				symbol(24+id,p,CW+1,0,tint,61./66.)
			else:
				symbol(16+id,p,CW+1,0,tint,61./66.)
				if (y==0 and x in [2,7,12]) or (y in [3,8] and x in [0,14]):
					symbol(32,p+Vector2(0,3),53,.092*sin(x+seconds*1.3))
	if w.stair!=Game.ABSENT:
		var door=pin(w.stair)
		drop(door+Vector2(0,21),28,9)
		symbol(9 if w.has_bell else 8,door-Vector2(0,8),82)
		if w.has_bell:
			symbol(13,door+Vector2(18+sin(seconds*4)*4,-32),16+5*sin(seconds*5))
	for q in w.buns:icon_on(q,7,58)
	if w.bell!=Game.ABSENT:
		var bp=pin(w.bell)
		var a=.33+sin(seconds*3.1)*.11
		draw_circle(bp,28.1,Color(1,.78,.31,a))
		draw_arc(bp,28,0,TAU,32,Color("f2d15b"),2.2,true)
		icon_on(w.bell,6,79)
		symbol(13,bp+Vector2(20,-26),18+4*sin(seconds*4),seconds*.26)
	for m in w.actors:
		if not m.aim.is_empty():threat(m)
	if command_at(pointer)=="S" and not w.packed and w.fits(w.pos,w.turn_axis(),false):
		for dx in [-1,0,1]:
			for dy in [-1,0,1]:
				var q=w.pos+Vector2i(dx,dy)
				if q!=w.pos and w.ground(q):draw_rect(Rect2(pin(q)-Vector2(29,27),Vector2(58,54)),GOLD,false,3)
	for m in w.actors:monster(m)
	lion()
	impact()
	panels()

func threat(m):
	var intensity=.29+.08*sin(seconds*5)
	for q in m.aim:
		var p=pin(q)
		var area=Rect2(p-Vector2(CW*.48,CH*.47),Vector2(CW*.96,CH*.94))
		fill(area,Color(.97,.111,.025,intensity),Color("b7251d"),1.9)
		if m.shot!="bolt":
			for k in [-1,1]:
				rule(p-Vector2(21*k,19),p+Vector2(21*k,19),RED,2.3)
	if m.shot=="bolt":
		var d=Vector2(m.look);var cross=Vector2(-d.y,d.x)
		for q in m.aim:
			var at=pin(q)
			for j in [-1,1]:
				var v=at+d*(16*j+fposmod(seconds*30.,20)-12)
				for k in [-1,1]:rule(v-cross*(8*k),v+d*6,FIRE,3.2)

func monster(m):
	var p=pin(m.p)
	var breathe=sin(seconds*4.83+m.id*4)
	var hue=Color.WHITE
	var scale=76. if m.kind!="lord" else 90.
	if elapsed<.23:
		for ev in w.events:
			if ev.get("id",-1)!=m.id:continue
			if ev.event=="march":
				var tx=clampf(elapsed/.18,0,1)
				p=pin(ev.from).lerp(p,smoothstep(0.0,1.0,tx))-Vector2(0,sin(tx*PI)*8)
			if ev.event=="hit":
				p.x+=sin(elapsed*89.)*5.14
				if elapsed<.136:hue=Color("ff8a65")
	drop(p+Vector2(0,19),23 if m.kind!="lord" else 30,8)
	var at=p+Vector2(0,-3+breathe*1.66)
	symbol(MONSTERS[m.kind],at,scale,.038*breathe,hue)
	var length=9 if m.top<5 else 8
	for k in range(m.top):
		var q=Vector2(at.x-m.top*length*.5+k*length,at.y-30)
		fill(Rect2(q,Vector2(length-1,6)),FIRE if k<m.hp else DARK,DARK,1.4)
	if not m.aim.is_empty():
		var v=at+Vector2(25,-21+sin(seconds*7)*3)
		draw_circle(v,10,DARK);draw_circle(v,8,FIRE)
		rule(v-Vector2(0,5),v+Vector2(0,.5),PAPER,3)
		draw_circle(v+Vector2(0,4),1.7,PAPER)

func lion():
	var p=pin(w.pos)
	var jitter=sin(seconds*4.48)
	var angle=0.0 if w.axis==Vector2i.RIGHT else PI/2
	var size=82.
	var length=71. if w.packed else 209. if w.axis==Vector2i.RIGHT else 193.
	var hue=Color.WHITE
	for ev in w.events:
		var t=clampf(elapsed/.171,0,1)
		if ev.event=="move":
			p=pin(ev.from).lerp(p,smoothstep(0,1,t))-Vector2(0,9*sin(t*PI))
		elif ev.event in ["spin","pivot"]:
			var u=smoothstep(0.,1.,clampf(elapsed/.224,0.,1.))
			if w.axis==trail_angle:angle+=sin(u*PI)*.681
			else:angle=lerpf(0. if trail_angle==Vector2i.RIGHT else -PI/2,PI/2 if w.axis==Vector2i.DOWN else 0.,u)
		elif ev.event=="poke":
			p+=Vector2(ev.dir)*sin(t*PI)*17.4
		elif ev.event=="hurt" and elapsed<.286:
			p.x+=sin(elapsed*132)*5.2;hue=Color("ff9784")if elapsed<.16 else Color.WHITE
		elif ev.event=="deny":
			p.x+=sin(t*TAU*2)*5.
		elif ev.event in ["pack","open"]:
			length=lerpf(194. if w.packed else 73.,length,smoothstep(0.,1.,t))
	if not w.packed:
		for d in [-1,1]:
			var v=p+Vector2(cos(angle)*CW,sin(angle)*CH)*d
			drop(v+Vector2(0,15),25,7)
	drop(p+Vector2(0,18),31,10)
	draw_arc(p,31.1,0,TAU,44,GOLD,3.7,true)
	draw_arc(p,34,0,TAU,44,DARK,1.3,true)
	if w.packed:
		symbol(10,p+Vector2(0,12),length,angle,Color.WHITE,.668)
	else:symbol(10,p+Vector2(0,2),length,angle,Color.WHITE,.687)
	var blink=fposmod(seconds+.231,3.83)<.118
	symbol(1 if blink else 0,p+Vector2(0,-10+jitter*1.3),size,jitter*.036,hue)
	if w.packed:
		var direction=Vector2(w.axis)
		symbol(10,p+Vector2(0,14),49,angle,Color.WHITE,1.273)
		for k in [-1,1]:draw_circle(p+direction*25*k,3,GOLD)

func impact():
	if elapsed>.623:return
	for ev in w.events:
		var p=pin(ev.p)
		var t=clampf(elapsed/.46,0.,1.)
		if ev.event=="bolt":
			var end=pin(ev.to)
			var a=p.lerp(end,clampf(elapsed/.146,0.,1.))
			rule(p,a,Color(1,.423,.136,1.-t),8);rule(p,a,Color(1,.926,.516,1.-t),3.4)
		if ev.event=="claw" and elapsed<.167:
			for q in ev.targets:
				draw_circle(pin(q),22,Color(.9,.12,.06,.346))
		if ev.event=="spin":
			draw_arc(p,58+38*t,TAU*t,TAU*t+PI*1.673,53,Color(1,.811,.254,1-t),10*(1-t)+.01,true)
			draw_arc(p,78+18*t,TAU*t+PI,TAU*t+PI*2.21,31,Color(1,.98,.66,1-t),4.6*(1-t)+.01,true)
		if ev.event in ["block","save","hit","fall","bell","eat","hurt"]:
			var id=14 if ev.event in ["block","save"] else 13
			var power=94 if ev.event in ["block","fall","bell","eat"] else 48
			symbol(id,p-Vector2(0,t*28),power*(.64+sin(t*PI)*.43),t*.42,Color(1,1,1,1.-t))
			for k in range(7):
				var ray=Vector2.from_angle(.11+k*TAU/7)
				var col=FIRE if ev.event=="hurt"else GOLD
				col.a=1.-t
				draw_circle(p+ray*(16+t*46),3.81*(1-t)+.001,col)
func panels():
	tag("floor"+str(w.floor_no),Vector2(391,54),32,GOLD)
	var gap=minf(42.5,344./w.full)
	for j in range(w.full):
		symbol(11 if j<w.life else 12,Vector2(478+gap*(j+.5),54),gap*1.28)
	for j in range(3):
		var here=Vector2(919+67*j,55)
		draw_circle(here,23,Color("3e443c"))
		symbol(6,here,62,0.,Color.WHITE if j<w.bells else Color(.69,.64,.545,.4))
	if rehearsal:
		tag("challenge",Vector2(1226,55),26,PAPER)
		button("home","back",rect(1310,32,92,47),"green",21)
	else:
		button("help","first",rect(1142,31,119,47),"green",22,"H")
		button("pause","pause",rect(1277,31,119,47),"green",22,"P")
	tag("seed",Vector2(1125,149),21,WOOD)
	digits("%06d"%w.ticket,Vector2(1332,149),26,DARK)
	tag("turn",Vector2(1125,192),21,WOOD)
	digits(w.turns,Vector2(1349,192),29,DARK)
	tag("score",Vector2(1125,239),21,WOOD)
	digits(w.scores,Vector2(1341,239),29,RED)
	var t="task1"if w.has_bell else "task0"if w.floor_no<3 else "task2"if w.bell==Game.ABSENT else "task3"
	if rehearsal:t="lesson1"
	tag(t,Vector2(1232,314),29,RED,.5,294)
	tag("stock",Vector2(1126,380),21,WOOD)
	if w.gifts.is_empty():
		tag("none",Vector2(1302,380),21,JADE)
	for k in range(w.gifts.size()):
		var name_gift=w.gifts[k]
		var x=1224+k*102
		symbol(33+Game.GIFTS.find(name_gift),Vector2(x,364),55)
		tag(name_gift,Vector2(x,403),20,DARK)
	var horizontal=w.axis==Vector2i.RIGHT
	var label=("handH"if horizontal else "handV")if w.packed else ("a"if horizontal else "v")
	tag(label,Vector2(1154,450),23,DARK)
	symbol(10,Vector2(1301,451),49 if w.packed else 117 if horizontal else 71,0 if horizontal else PI/2,Color.WHITE,.784 if horizontal else 1.16)
	if not rehearsal:
		button("U","up",rect(1195,498,74,54),"green",25)
		button("L","left",rect(1112,561,74,55),"green",25)
		button(".","idle",rect(1195,561,74,55),"paper",17)
		button("R","right",rect(1278,561,74,55),"green",25)
		button("D","down",rect(1195,625,74,53),"green",25)
		button("C","open"if w.packed else "pack",rect(1084,707,130,65),"paper",26,"C")
		button("S","spinPacked"if w.packed else "spin",rect(1226,707,151,65),"red",26)
	else:
		if tried:
			tag("lessonYes"if w.blocks else "lessonNo",Vector2(1232,545),23,RED,.5,293)
			tag("lessonNext",Vector2(1232,590),21,DARK,.5,293)
			button("test","again",rect(1091,629,281,57),"green",23)
			button("go","lessonGo",rect(1091,708,281,57),"red",24)
		else:
			tag("lesson2",Vector2(1232,541),20,DARK,.5,293)
			tag("lesson3",Vector2(1232,581),19,DARK,.5,295)
			button("S","spin",rect(1091,628,281,60),"red",24)
			button(".","idle",rect(1091,709,281,56),"green",24)
	var readout=w.last
	if readout in ["walk","idle","strike","arrive","open","pivot","spin","pack"] and w.warn_style()!="":
		readout=w.warn_style()
		if readout=="bow" and not w.packed:
			for m in w.actors:
				if m.shot=="bolt" and w.pos in m.aim:
					if m.look!=w.axis and m.look!=-w.axis:
						readout="bow";break
					readout="safe"
				if m.shot in ["slam","bite"] and w.pos in m.aim:
					readout="danger";break
	tag("m_"+readout,Vector2(70,854),25,GOLD if readout not in ["danger","bow","hurt"] else Color("ff8460"),0,681)
	if rehearsal:
		tag("st_tip",Vector2(1352,854),23,PAPER,1,610)
	elif playing:
		button("give","grab",rect(764,832,223,45),"red",22)
		button("halt","advance"if stop_roll else "stop",rect(999,832,156,45),"paper",20)
		button("tempo","rapid" if speed<=1 else "slow",rect(1166,832,137,45),"green",20)
		digits("%02d"%demo_index,Vector2(1340,854),23,PAPER)
	else:
		tag("st_touch" if floori(seconds/6)%2==1 else "st_start",Vector2(917,854),21,MINT)
		tag("dots",Vector2(1113,854),20,PAPER)
		tag("spin",Vector2(1184,854),20,GOLD)
		button("sound","mute" if fx_off else "sound",rect(1252,832,113,43),"green",21,"M")

func front():
	draw_texture(Fair,Vector2.ZERO)
	var wave=sin(seconds*2.7)
	for a in [0,1,2]:
		var v=[Vector2(1216,131),Vector2(784,359),Vector2(990,72)][a]
		var d=19.+8.*sin(seconds*3.0+a*1.726)
		symbol(13,v,d,wave*.321)
	button("go","enter",rect(119,523,436,94),"red",43)
	button("test","trial",rect(119,638,162,69),"paper",24)
	button("watch","film",rect(295,638,137,69),"green",24)
	button("help","first",rect(445,638,110,69),"green",23)
	tag("seed",Vector2(145,748),23,MINT)
	digits("%06d"%start_seed,Vector2(247,748),28,PAPER)
	button("new","new",rect(342,723,211,48),"green",20)

func manual():
	shade();scroll_box(rect(178,92,1084,713))
	tag("helpTitle",Vector2(720,157),55,CARMINE)
	for i in [0,1]:
		var x=459+i*521
		var idx=page*10+i*5
		tag("read"+str(idx),Vector2(x,243),32,JADE,.5,453)
		if page==0 and i==0:
			symbol(6,Vector2(x-100,326),121);symbol(9,Vector2(x+87,326),118)
		if page==0 and i==1:
			symbol(10,Vector2(x,344),261,-.113,Color.WHITE,.66);symbol(0,Vector2(x,310),101)
		if page==1 and i==0:
			for j in [0,1,2,3]:symbol(2+j,Vector2(x-150+100*j,330),104)
		if page==1 and i==1:
			for j in [0,1,2]:symbol(34+j,Vector2(x-94+94*j,334),89)
		for j in range(1,5):tag("read"+str(idx+j),Vector2(x,404+j*48),22,DARK,.5,462)
	rule(Vector2(720,228),Vector2(720,633),WOOD,1.6)
	button("flip","more"if page==0 else"prior",rect(318,670,215,63),"green",25)
	button("resume","close",rect(912,670,206,63),"red",25)
	digits(str(page+1)+"/2",Vector2(720,703),32,DARK)
	tag("helpExit",Vector2(720,769),19,WOOD)

func gift():
	shade();scroll_box(rect(200,128,1040,648))
	tag("giftTitle",Vector2(720,222),61,CARMINE)
	tag("giftNote",Vector2(720,294),25,DARK)
	for i in [0,1]:
		var id=w.options[i]
		var x=476+i*493
		symbol(33+Game.GIFTS.find(id),Vector2(x,410),206,sin(seconds*2.11+i)*.082)
		tag(id,Vector2(x,524),39,JADE)
		tag("g_"+id,Vector2(x,584),23,DARK,.5,459)
		button(str(i+1),"cardA"if i==0 else "cardB",rect(x-131,644,262,64),"red",27,str(i+1))
	rule(Vector2(720,333),Vector2(720,717),WOOD,1.5)
	if playing:tag("playing",Vector2(720,739),20,CARMINE)

func stopped():
	shade();scroll_box(rect(426,135,588,624))
	tag("stop",Vector2(720,224),49,CARMINE)
	button("resume","yes",rect(523,298,394,70),"red",31)
	button("help","first",rect(523,390,394,70),"green",28,"H")
	button("redo","same",rect(523,484,394,70),"paper",28,"R")
	button("home","menu",rect(523,578,394,70),"green",28)
	tag("m_wait",Vector2(720,700),21,DARK)

func result_card():
	shade();scroll_box(rect(274,125,892,662))
	var won=w.phase=="win"
	for i in [-1,1]:symbol(6 if won else 10,Vector2(720+i*299,235),147,sin(seconds+i)*.13)
	tag("winTitle"if won else "deadTitle",Vector2(720,236),61,RED)
	tag("endDemo"if playing else "happy"if won else "lose",Vector2(720,328),27,DARK)
	for j in range(4):
		var x=446+j*181
		tag(["turn","hit","blocked","score"][j],Vector2(x,410),23,WOOD)
		digits([w.turns,w.defeats,w.blocks,w.scores][j],Vector2(x,474),44,JADE)
	rule(Vector2(372,526),Vector2(1068,526),WOOD,1.5)
	button("redo","same",rect(327,585,209,66),"red",25,"R")
	button("review","watch",rect(551,585,147,66),"green",25)
	button("newgame","new",rect(712,585,214,66),"green",23)
	button("home","back",rect(942,585,151,66),"paper",24)
	tag("seed",Vector2(572,706),22,WOOD);digits("%06d"%w.ticket,Vector2(682,706),25,DARK)
	for k in range(3):symbol(6,Vector2(804+k*43,704),45,0,Color.WHITE if k<w.bells else Color(0,0,0,.26))

func _draw():
	buttons.clear()
	if which=="front":front()
	else:
		playfield()
		if w.phase=="gift":
			buttons.clear();gift()
		elif w.phase in ["dead","win"]:
			buttons.clear();result_card()
		if pause:
			buttons.clear();stopped()
	if under:
		buttons.clear();manual()
