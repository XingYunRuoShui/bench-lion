extends SceneTree
const Game=preload("res://code/crypt.gd")
const Tape=preload("res://code/score.gd")
func _initialize():
	var w=Game.new()
	w.start(Tape.TICKET)
	print("index,round,layer,action,x,y,bench,hp,remedy,blocks,ever_killed,bells,score,phase,event")
	var k=0
	for key in Tape.STRING:
		k+=1
		if not w.command(key):
			push_error("Invalid move at "+str(k));quit(1);return
		var direction="H" if w.axis==Vector2i.RIGHT else "V"
		if w.packed:direction="Carry-"+direction
		print("%d,%d,%d,%s,%d,%d,%s,%d,%d,%d,%d,%d,%d,%s,%s"%[k,w.turns,w.floor_no,key,w.pos.x,w.pos.y,direction,w.life,w.food,w.blocks,w.defeats,w.bells,w.scores,w.phase,w.last])
	quit()
