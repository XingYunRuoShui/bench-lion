const {fs,path,root,board,white,ink,PI}=require('./ink.cjs')
const {c,g,p,l,e,o,b,at,txt,save,thumb}=board(3072,1536,1)
const cards={}
let x=4,y=4,h=0
function note(key,str,ft='Body',sz=44){
 if(key in cards)throw Error(key)
 g.font=sz+'px "'+ft+'"'
 const w=Math.ceil(g.measureText(str).width)+14,H=Math.ceil(sz*1.42)+4
 if(x+w>3068){y+=h+3;h=0;x=4}
 if(y+H>1532)throw Error([key,x,y])
 txt(str,x+7,y+H*.495,sz,white,ft)
 cards[key]=[x,y,w,H]
 h=Math.max(h,H);x+=w+3
}
const lines={
 enter:'开锣下地宫',trial:'试凳挡箭',film:'看一局',first:'走法',new:'换张地宫图',back:'返回',next:'再来一局',same:'原图重来',again:'再试',yes:'继续走',stop:'停一停',watch:'回看',grab:'我来接手',advance:'继续放',speed:'倍速',slow:'常速',rapid:'快放',open:'放凳',pack:'收凳',spin:'转凳',idle:'等一拍',spinPacked:'换方向',left:'左',right:'右',up:'上',down:'下',leftSpin:'转',pause:'暂停',sound:'响',mute:'静',menu:'回庙会',
 floor1:'头一层',floor2:'第二层',floor3:'最底层',heart:'体力',bell:'铜铃',turn:'回合',score:'彩头',stock:'本领',seed:'局号',none:'还没有',a:'横凳',v:'竖凳',s:'收起',handH:'收 · 横',handV:'收 · 竖',got:'已入袋',missing:'还没拿',lord:'打败守钟王',intro:'带着铜铃去门口',food:'寿桃包',dots:'空格',close:'关上',read:'走法',startWith:'开局',testHint:'入门先试三拍',
 task0:'先去捡铜铃',task1:'去门楼下',task2:'打败守钟王',task3:'去捡掉落的铃',over:'本局完',replay:'回放',playing:'示范局',cancel:'退出示范',bracket:'【',enterHint:'回车',action:'这一步',hit:'击倒',blocked:'挡箭',takeBell:'取铃',history:'已过',order:'先试着左右走。',
 winTitle:'三铃齐响',deadTitle:'凳子丢啦',giftTitle:'领一道彩头',giftNote:'只能带走一样，下层照样生效。',draw:'种子不变，再走一次。',lose:'没了体力。下一局从头一层开始。',happy:'糖人摊都收了，门口这才重新响起铃声。',endDemo:'示范走完了。试试你自己的走法。',playback:'回看这一局',endTape:'这局只录到这里。',restore:'再看走法',challenge:'试凳',lesson1:'一支箭，怎么挡？',lesson2:'弓手瞄准了。先别走。',lesson3:'空格竖凳，或按句号等一拍。',lessonEnd:'再看另一个结果',lessonYes:'铛！箭先撞到了凳头。',lessonNo:'箭从凳子中间穿过。',lessonNext:'换个动作，再来一遍。',lessonGo:'现在下地宫',lessonMsg:'箭从头顶来。红色箭道已经定好。',lessonMsg2:'转凳朝上，或者原地等。',end:'曲终',cardA:'取左边',cardB:'取右边',helpTitle:'长凳怎么使',helpExit:'盖上走法，局面原样留着。',edition:'三折地宫 · 第一回',more:'往后翻',prior:'往前翻',
 st_turn:'按方向走一格，遇怪打一下。',st_spin:'扫八邻。正面一下，斜角两下。',st_bell:'捡铃，进门，过门挑本领。',st_foe:'红纹先警告，下一拍才出手。',st_fold:'窄口按 C 收凳，出来再放。',st_tip:'挡箭时，凳头要对着来箭。',st_life:'寿桃包能回两点体力。',st_start:'方  向  键  走  动',st_touch:'也可以点右边按钮',legal:'本玩法和角色均为原创。',gallery:'分件台',gallery1:'石狮 · 眨眼 · 灰鼠 · 射手 · 角怪 · 守钟王',gallery2:'上行是角色与道具，中间是墙和砖，下面是本领。',gallery3:'左右选分件，空格横竖试凳。',gallery4:'第',gallery5:'号分件',gallery6:'起始工程　·　未装入规则',
}
const messages={
 arrive:'先找铃。点“走法”看说明。',wall:'凳头顶住墙了。按 C 收起来。',noswing:'转不开，旁边有墙。先收凳。',blocked:'放不下。空格换朝向再试。',strike:'拿凳头顶它一下！',walk:'走了一格。',pivot:'收着换方向，不会扫怪。',spin:'转过九十度，斜角打两下。',stuck:'怪没让开，打中了但没转过去。',pack:'收好凳子，能钻窄口了。',open:'放开凳子，两头能挡箭。',idle:'等了一拍。',eat:'吃个寿桃包，回点体力。',bell:'铜铃到手，去门口。',locked:'门没开，少一只铜铃。',gift:'挑一样本领接着走。',win:'三铃齐响。',dead:'石狮子没力气了。',save:'护狮符替你挨了一下。',hurt:'挨了一下，留神红色预告。',block:'铛！凳头挡住了箭。',dropped:'铃掉在地上，快去捡。',danger:'下回合，红格里有招！',bow:'红色箭道，转凳顺着它挡。',safe:'凳头对准了，等一拍就能挡箭。',wait:'停在这里，没有消耗回合。',lesson:'先别动，抬头看看箭道。'
}
let lessons=[
 ['先把铃带到门楼','拿铃要站在它上面。凳脚碰到不算。','前两层过门选一项本领。','最底层先打倒守钟王，再去捡铃。','每层有三个寿桃包，吃了能回血。'],
 ['挪、扫、收','方向键或 WASD 走，撞怪打一下。','空格转凳，旁边一圈都能打到。','遇墙收凳。收着转向不伤怪。','C 再次放下。原地等一拍按句号。'],
 ['看见红色先别慌','怪物先亮出要打的格子，下一步才打。','避开红格。也能顺着箭道把凳头转过去。','灰鼠咬一格。射手最远瞄七格。','角怪和守钟王砸身边一圈，伤两点。'],
 ['没有时间限制','操作被墙挡住，怪物也不动。','横竖两头都有怪时，一扫未必能转开。','走法或暂停页都不花回合。','回看时，按回车从这一拍接手。'],
]
for(const [key,str]of Object.entries(lines))note(key,str,['enter','winTitle','deadTitle','giftTitle','helpTitle','lesson1','gallery','floor1','floor2','floor3'].includes(key)?'Kai':'Body',key.endsWith('Title')||key=='enter'?72:42)
for(const [key,str]of Object.entries(messages))note('m_'+key,str,'Body',33)
let i=0
for(const article of lessons)for(const s of article)note('read'+(i++),s,'Body',33)
for(const [key,s,d]of [
 ['crest','红穗','体力上限加二，现在也回两点。'],['plank','包铁凳','展开凳子撞怪，多打一点。'],
 ['radish','大口福','立刻回两点。以后包子回三点。'],['gild','回马箭','成功挡箭，反弹两点伤害。'],
 ['lion','护狮符','每层第一次受伤时免去伤害。'],['tiger','虎爪','每次横扫多打一点。']]){note(key,s,'Kai',57);note('g_'+key,d,'Body',36)}
for(let k of '0123456789ABCDEFHILMNOPRSTVXYZ.<>[]/-+:#×=')note('k'+k,k,'Number',54)
console.log('texture rows',y+h,'labels',Object.keys(cards).length)
const dest=path.join(root,'names.gd')
fs.writeFileSync(dest,'extends RefCounted\nconst SLOTS = '+JSON.stringify(cards,null,0)+'\n')
save('names')
