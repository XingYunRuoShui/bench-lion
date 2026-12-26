extends Node2D
# Fixed label plates. The game does not load fonts from the host.
const Tiles=preload("res://art/tiles.webp")
const Names=preload("res://art/names.png")
const Letters=preload("res://art/names.gd")
const Fair=preload("res://art/fair.webp")
const Hall=preload("res://art/hall.webp")
const DARK=Color("131d28")
const JADE=Color("16584d")
const MINT=Color("8ce4b2")
const PAPER=Color("ffefca")
const GOLD=Color("ffc451")
const RED=Color("bc3929")
const FIRE=Color("fa5a32")
const CARMINE=Color("6a2232")
const BLACK=Color("0c1920")
const WOOD=Color("995628")
const CHALK=Color("fffada")
const PARCH=Color("eed399")
const GUIDE=Color("276657")
var seconds=0.0
var pointer=Vector2(-1,-1)
var buttons=[]

func rect(x,y,w,h):
	return Rect2(x,y,w,h)

func fill(area,col,line=null,w=2.0):
	draw_rect(area,col)
	if line!=null:draw_rect(area,line,false,w)

func symbol(i,p,d,angle=0.0,modulate_color=Color.WHITE,ratio=1.0):
	draw_set_transform(p,angle,Vector2(d/256.0,d*ratio/256.0))
	draw_texture_rect_region(Tiles,Rect2(-128,-128,256,256),Rect2((int(i)%8)*256+2,floori(i/8.0)*256+2,252,252),modulate_color)
	draw_set_transform(Vector2.ZERO)

func lwidth(txt,size):
	var e=Letters.SLOTS.get(txt)
	if e==null:return 0
	return e[2]*size*1.395/e[3]

func tag(txt,p,size=24,col=PAPER,origin=.5,cap=0):
	var item=Letters.SLOTS.get(txt)
	if item==null:
		push_warning("Missing label: "+str(txt));return
	var height=size*1.395
	var width=item[2]*height/item[3]
	if cap>0 and width>cap:
		height*=cap/width;width=cap
	var pos=Vector2(p.x-origin*width,p.y-height*.5).round()
	draw_texture_rect_region(Names,Rect2(pos,Vector2(width,height)),Rect2(item[0],item[1],item[2],item[3]),col)

func digits(value,p,size=25,col=PAPER,origin=.5):
	var word=str(value)
	var adv=size*.582
	var x=p.x-adv*(word.length()-1)*origin
	for letter in word:
		if letter!=" ":tag("k"+letter,Vector2(x,p.y),size,col)
		x+=adv

func rule(a,b,col,width=2.0):
	draw_line(a,b,col,width,true)

func plaque(area,base,edge):
	fill(area,base,BLACK,3)
	draw_rect(area.grow(-5),edge,false,1.5)
	for sx in [area.position.x+5,area.end.x-5]:
		for sy in [area.position.y+5,area.end.y-5]:
			draw_circle(Vector2(sx,sy),2.25,edge)

func button(id,title,area,tone="red",size=24,shortcut=""):
	buttons.append({"box":area,"key":id})
	var dark=tone=="green" or tone=="red"
	var bg=JADE if tone=="green" else RED if tone=="red" else Color("ffebbf")
	var fg=PAPER if dark else DARK
	var edge=GOLD if dark else WOOD
	var hover=area.has_point(pointer)
	if hover:
		area=Rect2(area.position+Vector2(0,-3),area.size)
		bg=FIRE if tone=="red" else Color("187f68")if tone=="green"else GOLD
	fill(Rect2(area.position+Vector2(2,4),area.size),BLACK)
	plaque(area,bg,edge)
	var remain=0.0
	if shortcut!="":
		remain=maxf(35,shortcut.length()*13+14)
		var badge=rect(area.end.x-remain-8,area.get_center().y-13,remain,26)
		fill(badge,BLACK if dark else WOOD)
		digits(shortcut,badge.get_center(),20,GOLD if dark else PAPER)
	tag(title,area.get_center()-Vector2(remain*.49,0),size,fg,.5,area.size.x-20-remain)

func command_at(q):
	for i in range(buttons.size()-1,-1,-1):
		if buttons[i].box.has_point(q):return buttons[i].key
	return ""

func at_center(i,p,size):
	symbol(i,p,size,0,Color(0,0,0,.3),.93)
	symbol(i,p-Vector2(2,4),size)

func shade():
	fill(rect(0,0,1440,900),Color(0.035,0.074,0.083,.77))

func scroll_box(area):
	fill(Rect2(area.position+Vector2(11,13),area.size),Color(0,0,0,.45))
	plaque(area,PARCH,WOOD)
	for y in [area.position.y,area.end.y]:
		fill(rect(area.position.x-19,y-10,area.size.x+38,20),CARMINE,DARK,3)
		for x in [area.position.x-12,area.end.x-2]:fill(rect(x,y-13,14,26),GOLD,DARK,2)
