extends SceneTree
const Game=preload("res://code/crypt.gd")
const Record=preload("res://code/score.gd")
func _initialize():
	var prefix=Record.STRING.left(14)
	print("Seed=",Record.TICKET," prefix=",prefix)
	for key in ["D","S","."]:
		var w=Game.new()
		w.start(Record.TICKET)
		for letter in prefix:w.command(letter)
		if w.pos!=Vector2i(12,6) or w.axis!=Vector2i.DOWN or w.warn_style()!="bow":
			push_error("Expected the archer at step 14");quit(1);return
		var ok=w.command(key)
		print(key,"  x=",w.pos.x,"  y=",w.pos.y,"  health=",w.life,"  blocks=",w.blocks,"  score=",w.scores,"  last=",w.last)
		if not ok or w.turns!=15:
			quit(1);return
	quit()
