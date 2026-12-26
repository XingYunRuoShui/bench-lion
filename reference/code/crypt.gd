extends RefCounted
# The rules keep no scene nodes. One accepted instruction advances one turn.
const W=15
const H=11
const FLOOR=0
const STONE=1
const FOUR=[Vector2i.RIGHT,Vector2i.DOWN,Vector2i.LEFT,Vector2i.UP]
const ORDERS=["R","D","L","U","S","C","."]
const ABSENT=Vector2i(-20,-20)
const GIFTS=["crest","plank","radish","gild","lion","tiger"]
var rng=RandomNumberGenerator.new()
var ticket=2718
var board=[]
var floor_no=1
var phase="walk"
var pos=Vector2i(2,5)
var axis=Vector2i.RIGHT
var packed=false
var life=7
var full=7
var stair=ABSENT
var bell=ABSENT
var has_bell=false
var buns=[]
var gifts=[]
var options=[]
var actors=[]
var events=[]
var turns=0
var defeats=0
var blocks=0
var scores=0
var bells=0
var tries=0
var parries=0
var last="arrive"
var record=[]
var uid=0
var scars=0
var spins=0
var food=0
var floor_turns=0

func start(n=2718):
	ticket=clampi(n,1,999999)
	rng.seed=ticket
	life=7; full=7; defeats=0; scores=0; blocks=0; turns=0
	uid=0; bells=0; parries=0; scars=0; spins=0; food=0
	options=[]; gifts=[]; record=[]; events=[]
	plant(1)

func decor(q):
	# Does not touch the gameplay random stream.
	return posmod(ticket*7+q.x*71+q.y*53+floor_no*67+q.x*q.y*211,13)

func ground(q):
	if q.x<0 or q.x>=W or q.y<0 or q.y>=H:return false
	return board[q.y*W+q.x]==FLOOR

func brick(q,v=STONE):
	board[q.y*W+q.x]=v

func parts(p,a,folded):
	return [p] if folded else [p-a,p,p+a]

func seats():
	return parts(pos,axis,packed)

func fits(p,a,folded):
	for q in parts(p,a,folded):
		if not ground(q):return false
	return true

func who(q):
	for m in actors:
		if m.p==q and m.hp>0:return m
	return null

func reach(from,avoid_ends=false):
	var d={}; d[from]=0
	var todo=[from]
	var head=0
	while head<todo.size():
		var p=todo[head];head+=1
		for dir in FOUR:
			var q=p+dir
			if not ground(q) or q in d:continue
			if avoid_ends and not packed and (q==pos+axis or q==pos-axis):continue
			d[q]=d[p]+1; todo.append(q)
	return d

func corridor(col,main_gap,other_gap):
	for y in range(1,H-1):
		if y!=main_gap and y!=other_gap:brick(Vector2i(col,y))

func clear_map():
	board=[];board.resize(W*H);board.fill(FLOOR)
	for x in range(W):
		brick(Vector2i(x,0));brick(Vector2i(x,H-1))
	for y in range(1,H-1):
		brick(Vector2i(0,y));brick(Vector2i(W-1,y))

func plan():
	# A bend in each wall always admits the folded lion. Only keep optional stones
	# when every walkable tile is reachable from the entrance.
	clear_map()
	var a=rng.randi_range(4,5);var b=rng.randi_range(9,10)
	var swap=rng.randi_range(0,1)
	var p=rng.randi_range(2,4);var q=rng.randi_range(6,8)
	if floor_no==1:p=5
	corridor(a,p,q)
	corridor(b,rng.randi_range(2,4),rng.randi_range(6,8))
	var break_x=rng.randi_range(a+1,b-1)
	for x in range(a+1,b):
		if x!=break_x:brick(Vector2i(x,5))
	stair=Vector2i(12,2+6*swap)
	bell=Vector2i(12,8-6*swap)
	var keep=[pos,pos-axis,pos+axis,stair,bell,Vector2i(12,5),Vector2i(11,5)]
	for i in range(floor_no*3+3):
		var v=Vector2i(rng.randi_range(1,W-2),rng.randi_range(1,H-2))
		if v in keep or not ground(v) or v.x==a or v.x==b or (v.x==break_x and v.y==5):continue
		if v.distance_to(pos)<2.4 or v.distance_to(bell)<1.4 or v.distance_to(stair)<1.4:continue
		brick(v)
		if reach(pos).size()!=board.count(FLOOR):brick(v,FLOOR)
	return ground(pos) and reach(pos).size()==board.count(FLOOR)

func spawn(kind,p):
	uid+=1
	var hp={"rat":2,"arch":2,"mask":3,"lord":6}[kind]
	var m={"id":uid,"p":p,"kind":kind,"hp":hp,"top":hp,"aim":[],"shot":"","cd":0,"look":Vector2i.ZERO}
	actors.append(m)
	return m

func slots(left,right,near,avoid=[]):
	var pool=[]
	for y in range(1,H-1):
		for x in range(left,right+1):
			var v=Vector2i(x,y)
			if not ground(v) or v in avoid or v in [bell,stair] or v in buns or who(v)!=null or v.distance_to(pos)<near:continue
			pool.append(v)
	if pool.is_empty():return ABSENT
	return pool[rng.randi_range(0,pool.size()-1)]

func plant(n):
	floor_no=n;phase="walk";has_bell=false;floor_turns=0
	packed=false;axis=Vector2i.RIGHT;pos=Vector2i(2,5);parries=0
	actors=[]; buns=[];options=[];tries=1
	while not plan():tries+=1
	if n==3:
		spawn("lord",bell);bell=ABSENT
	var guard=Vector2i(12,5)
	spawn("arch",guard)
	for kind in [["rat","rat","arch"],["rat","mask","rat","arch","rat"],["rat","mask","arch","mask","rat"]][n-1]:
		var square=slots(1,13,3.9)
		if square!=ABSENT:spawn(kind,square)
	for r in [[1,5],[6,9],[10,13]]:
		var t=slots(r[0],r[1],1.7)
		if t!=ABSENT:buns.append(t)
	last="arrive";events=[{"event":"arrive","p":pos,"n":n}]

func emit_event(kind,p,n=0,more={}):
	var e={"event":kind,"p":p,"n":n}
	e.merge(more)
	events.append(e)

func harm(m,power):
	if m==null or m.hp<1:return
	m.hp=maxi(0,m.hp-power)
	scores+=2
	emit_event("hit",m.p,power,{"id":m.id,"kind":m.kind})
	if m.hp==0:
		defeats+=1; scores+=20 if m.kind!="lord" else 100
		emit_event("fall",m.p,0,{"kind":m.kind})
		if m.kind=="lord":bell=m.p;last="dropped"

func turn_axis():
	return Vector2i.DOWN if axis==Vector2i.RIGHT else Vector2i.RIGHT

func command(order):
	if phase=="gift":return choose(order)
	if phase!="walk" or not order in ORDERS:return false
	events=[]
	var offset=ORDERS.find(order)
	if offset<4:
		var q=pos+FOUR[offset]
		if not fits(q,axis,packed):return deny("wall")
		var seen=[]
		for t in parts(q,axis,packed):
			var monster=who(t)
			if monster!=null:seen.append(monster)
		if not seen.is_empty():
			last="strike"
			for m in seen:harm(m,2 if ("plank" in gifts and not packed)else 1)
			emit_event("poke",pos,0,{"dir":FOUR[offset]})
		else:
			var old=pos;pos=q
			emit_event("move",q,0,{"from":old})
			last="walk"
	elif order=="S":
		var a=turn_axis()
		if not fits(pos,a,packed):return deny("noswing")
		if packed:
			axis=a;last="pivot";emit_event("pivot",pos)
		else:
			last="spin";spins+=1
			for m in actors:
				var v=m.p-pos
				if maxi(absi(v.x),absi(v.y))==1:
					var power=2 if v.x*v.y!=0 else 1
					harm(m,power+(1 if "tiger"in gifts else 0))
			if who(pos+a)==null and who(pos-a)==null:axis=a
			else:last="stuck"
			emit_event("spin",pos,0,{"axis":axis})
	elif order=="C":
		if packed:
			if not fits(pos,axis,false) or who(pos-axis)!=null or who(pos+axis)!=null:return deny("blocked")
		packed=not packed
		last="pack" if packed else "open";emit_event(last,pos)
	else:last="idle";emit_event("idle",pos)
	actors=actors.filter(func(m):return m.hp>0)
	record.append(order);turns+=1;floor_turns+=1
	collect()
	if phase=="walk":enemy_turn()
	return true

func deny(why):
	last=why;emit_event("deny",pos)
	return false

func collect():
	if pos in buns and life<full:
		buns.erase(pos)
		var amount=mini(3 if "radish" in gifts else 2,full-life)
		life+=amount;food+=1;last="eat";emit_event("eat",pos,amount)
	if bell==pos:
		has_bell=true;bell=ABSENT;last="bell";bells+=1;scores+=50;emit_event("bell",pos)
	if pos==stair:
		if not has_bell:last="locked";emit_event("locked",pos);return
		scores+=40
		if floor_no==3:
			phase="win";last="win";scores+=life*5;emit_event("win",pos)
		else:
			var stock=GIFTS.duplicate()
			for held in gifts:stock.erase(held)
			for i in range(2):options.append(stock.pop_at(rng.randi_range(0,stock.size()-1)))
			phase="gift";last="gift";emit_event("gift",pos)

func choose(order):
	if order not in ["1","2"]:return false
	var take=options[int(order)-1]
	record.append(order);gifts.append(take)
	if take=="crest":full+=2;life+=2
	if take=="radish":life=mini(life+2,full)
	plant(floor_no+1)
	return true

func direction(p,q):
	if p.x==q.x:return Vector2i(0,signi(q.y-p.y))
	if p.y==q.y:return Vector2i(signi(q.x-p.x),0)
	return Vector2i.ZERO

func line(p,d):
	var result=[]
	if d==Vector2i.ZERO:return result
	for step in range(1,8):
		var q=p+step*d
		if not ground(q):break
		result.append(q)
	return result

func warn(m,style,tiles,d=Vector2i.ZERO):
	m.aim=tiles;m.shot=style;m.look=d
	emit_event("warn",m.p,0,{"kind":style})

func pay_hit(m,amount):
	if "lion"in gifts and parries==0:
		parries=1;last="save";emit_event("save",pos);return
	life=maxi(0,life-amount);scars+=amount
	last="hurt";emit_event("hurt",pos,amount,{"from":m.p})
	if life<=0:phase="dead";last="dead";emit_event("dead",pos)

func discharge(m):
	var stopped=false
	if m.shot=="bolt":
		emit_event("bolt",m.p,0,{"to":m.aim.back()})
		for q in m.aim:
			if not packed and q in [pos-axis,pos+axis]:
				blocks+=1;stopped=true;last="block";scores+=8
				events.back()["to"]=q;emit_event("block",q)
				if "gild"in gifts:harm(m,2)
				break
			if q==pos or who(q)!=null:break
			if not ground(q):break
		if not stopped:
			for q in m.aim:
				if q==pos:pay_hit(m,1);break
				if who(q)!=null:break
	else:
		emit_event("claw",m.p,0,{"targets":m.aim.duplicate()})
		if pos in m.aim:pay_hit(m,2 if m.kind in ["mask","lord"]else 1)
	m.aim=[];m.shot="";m.cd=1

func enemy_turn():
	var distance=reach(pos,true)
	for m in actors:
		if phase!="walk":break
		if m.hp<=0:continue
		if not m.aim.is_empty():discharge(m);continue
		if m.cd>0:m.cd-=1;continue
		var delta=pos-m.p;var dx=absi(delta.x);var dy=absi(delta.y)
		if m.kind=="arch":
			var d=direction(m.p,pos);var sight=line(m.p,d)
			if pos in sight:warn(m,"bolt",sight,d);continue
		if (m.kind=="mask"or m.kind=="lord") and maxi(dx,dy)<=1:
			var ring=[]
			for x in [-1,0,1]:
				for y in [-1,0,1]:
					var q=m.p+Vector2i(x,y)
					if m.p!=q and ground(q):ring.append(q)
			warn(m,"slam",ring);continue
		if dx+dy==1:warn(m,"bite",[pos]);continue
		if not distance.has(m.p) or distance[m.p]>[5,6,8][floor_no-1]:continue
		if m.kind=="lord" and distance[m.p]>4:continue
		if (floor_turns+m.id)%2!=0 and m.kind!="lord":continue
		var to=m.p
		for j in range(4):
			var walk=m.p+FOUR[(m.id+j)%4]
			if walk==pos or not distance.has(walk) or distance[walk]>=distance[to] or who(walk)!=null:continue
			to=walk
		if to!=m.p:
			var old=m.p;m.p=to
			emit_event("march",to,0,{"id":m.id,"from":old})
	actors=actors.filter(func(m):return m.hp>0)

func result():
	return {"seed":ticket,"floor":floor_no,"phase":phase,"life":life,"max":full,"turns":turns,"spins":spins,"blocks":blocks,"defeats":defeats,"score":scores,"bells":bells,"gifts":gifts.duplicate(),"pos":[pos.x,pos.y],"food":food}
func lesson():
	start(2718);clear_map()
	actors=[];buns=[];pos=Vector2i(7,7)
	for y in range(1,H-1):
		for x in range(1,W-1):
			if not (4<=x and x<=10):brick(Vector2i(x,y))
	for q in [Vector2i(5,3),Vector2i(9,3),Vector2i(5,5),Vector2i(9,5)]:
		brick(q)
	stair=ABSENT;bell=ABSENT
	var archer=spawn("arch",Vector2i(7,2))
	warn(archer,"bolt",line(archer.p,Vector2i.DOWN),Vector2i.DOWN)
	last="lesson";events=[]

func warn_style():
	for m in actors:
		if m.shot=="bolt" and pos in m.aim:return "bow"
	for m in actors:
		if pos in m.aim:return "danger"
	return ""
