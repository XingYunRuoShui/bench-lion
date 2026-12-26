extends RefCounted
# Brief synthesized wood, paper, and bronze transients. No melody or background track.
var sounds={}
var voice
func set_up(host):
	voice=AudioStreamPlayer.new()
	host.add_child(voice)
	voice.volume_db=-9.0
	for info in [["knock",.089,309.,.28],["hit",.158,189.,.66],["block",.26,1137.,.102],["bell",.344,751.,.063],["move",.067,127.,.738],["hurt",.286,111.,.512],["spin",.173,77.,.929]]:
		sounds[info[0]]=sound(info[1],info[2],info[3])
func sound(duration,pitch,hiss):
	var rate=24000
	var clip=AudioStreamWAV.new()
	clip.format=AudioStreamWAV.FORMAT_16_BITS;clip.mix_rate=rate;clip.stereo=false
	var pcm=PackedByteArray();var count=int(duration*rate)
	pcm.resize(count*2)
	var dice=RandomNumberGenerator.new();dice.seed=count+123
	var noise=0.0
	for i in count:
		var time=float(i)/rate;var u=time/duration
		noise=lerpf(noise,dice.randf_range(-1.,1.),.322)
		var phase=TAU*pitch*time*(1.-.041*u*hiss)
		var tone=(sin(phase)+.29*sin(phase*2.736)+.25*sin(phase*1.974))*.65
		var env=exp(-5.5*u)*minf(1.,u*71.)
		if hiss>.9:env=sin(u*PI)*.645
		var s=clampf(env*lerpf(tone,noise,hiss),-.99,.99)
		pcm.encode_s16(i*2,int(s*30000))
	clip.data=pcm
	return clip
func tap(id):
	voice.stream=sounds.get(id,sounds.knock)
	voice.play()
