const {fs,path,root,board,r,U,pick,ink,black,brush,bone,white,gold,ochre,ruby,red,wine,plum,melon,jade,leaf,pine,teal,sky,navy,lake,lav,grape,sin,cos,abs,min,max,round,floor,PI,atan2,TAU,loadImage}=require('./ink.cjs')
let art
function scenery(title){
 const {g,p,l,e,o,b,at,mirror,radial,txt,patina,save,thumb}=board(1440,900,1)
 const paper='#efd899',dim='#254345',amber='#edae46',rust='#652333',green='#0e3d3b'
 function cut(k,x,y,d,angle=0){
   at(x,y,angle,()=>g.drawImage(art,256*(k%8),256*floor(k/8),256,256,-d/2,-d/2,d,d))
 }
 function cloud(x,y,d,col=gold,stroke=ink){
  at(x,y,0,()=>{
   p('M-89 9H-23A12 12 0 0 1 -18 -14Q-2 -39 13 -14A15 15 0 0 1 34 -2H79Q86 2 79 5H39Q31 8 36 11H58Q63 14 58 17H5L-1 13H-89Q-94 12 -89 9Z',col,stroke,2.1)
   l('M-31 4H18Q26 4 23 -2Q21 -8 16 -6M-15 -6Q-10 -21 1 -14',stroke,1.7)
  },d)
 }
 function bellPattern(x,y,d){
   at(x,y,PI/4,()=>{b(-18,-18,36,36,wine,gold,2);b(-12,-12,24,24,null,gold,1.3);o(0,0,5,gold,null)},d)
 }
 function band(x,y,w,high){
  b(x,y,w,high,plum,ink,4)
  b(x+10,y+3,w-18,high-5,wine,gold,2)
  for(let i=0;i<Math.floor((w-15)/45);i++){
   let a=x+i*45+35
   l([[a-23,y+7],[a-5,y+7],[a-5,y+high-8],[a-16,y+high-8],[a-16,y+15],[a-10,y+15]],amber,1.6)
   l([[a+22,y+high-7],[a+1,y+high-7],[a+1,y+7],[a+14,y+7],[a+14,y+high-15],[a+8,y+high-15]],amber,1.6)
  }
 }
 function logo(x,y,scale){
  // The display title is three hand-plotted ink stamps. The regular captions use fixed labels.
  const chars=[
   ['M34 3L44 2L40 130L29 133Z','M3 32L65 22L61 37L3 42Z','M29 41L37 45Q32 74 1 104L0 89L14 68Z','M38 46L64 64L55 76L35 56Z',
   'M56 19L116 0L124 14L71 27Q76 112 46 134L43 121Q61 93 56 19Z','M68 51L114 34L125 46Q110 115 66 133L63 121Q97 100 107 51L68 63Z',
   'M80 52Q99 95 135 118L119 134Q89 111 71 60Z'],
   ['M14 10L55 4L64 17Q49 54 3 69L2 58Q32 40 44 19L18 24Z','M17 27L33 40L22 47L9 36Z','M72 0Q96 41 133 52L123 65Q80 47 61 10Z',
   'M81 20L96 0L107 11L89 26Z','M98 35L116 15L126 24L107 41Z','M35 48L98 43L96 54L33 59Z',
   'M23 63L108 57L107 82L28 87ZM38 69L40 77L93 73L94 67Z','M28 86L44 93L39 102L20 93Z','M90 84L107 86L92 99L77 99Z','M13 101L113 94L117 105L15 111Z',
   'M34 107L88 104L89 119L107 119L119 109L127 124L117 133L76 132L72 114L46 115L23 135L7 128Z'],
   ['M35 4L49 9L30 42L30 132L17 133L18 58L1 75L1 57Z','M47 24L121 16L125 29L43 36Z',
   'M75 2L89 1Q96 107 45 132L38 122Q80 90 75 2Z','M52 38L68 55L56 64L41 46Z','M109 31L122 41L103 59L93 55Z',
   'M37 73L124 62L129 78L37 86Z','M84 78Q106 108 137 116L124 132Q92 117 76 85Z']]
  at(x,y,-.06,()=>{
   for(let [xx,yy,co,st,t] of [[6,9,ink,ink,8],[1,3,ruby,ruby,7],[0,0,bone,null,0]]){
    for(let j=0;j<3;j++)at(xx+j*149,yy+(j==1?-7:3),[.034,-.039,.011][j],()=>{for(const str of chars[j])p(str,co,st,t)})
   }
  },scale)
 }
 b(0,0,1440,900,title?green:'#10262c',null)
 for(let j=-2;j<19;j++)for(let i=-1;i<26;i++){
  let x=70*i+(j%2)*35,y=j*58
  at(x,y,0,()=>{
   p('M0 -17Q4 -4 21 0Q3 3 0 17Q-4 3 -21 0Q-4 -3 0 -17Z',null,title?'#20514a':'#19383b',1.8)
   o(0,0,4,title?'#20514a':'#19383b',null)
  })
 }
 if(title){
   const X=980,Y=406
   o(X,Y,416,ink,null)
   o(X,Y,402,'#cf4226',gold,4)
   for(let i=0;i<36;i++){
    let a=TAU*i/36
    p([[X,Y],[X+396*cos(a),Y+396*sin(a)],[X+396*cos(a+.087),Y+396*sin(a+.087)]],'#f27136',null)
   }
   for(let k=0;k<4;k++)o(X,Y,393-k*11,null,k%2?gold:'#902b1f',k%2?3:1.4)
   for(let i=0;i<125;i++){
    let a=TAU*i/125,ln=U(218,344)
    l([[X+cos(a)*ln,Y+sin(a)*ln],[X+cos(a)*356,Y+sin(a)*356]],'#ffdd8475',U(.92,3.13))
   }
   cloud(654,175,1.35,bone,wine);cloud(1320,286,1.4,bone,wine);cloud(1160,73,1,bone,wine)
   cloud(946,735,2.37,bone,wine);cloud(572,639,1.4,gold,ink)
   for(let j=0;j<110;j++){
    let a=U(0,TAU),d=U(205,451)
    at(X+cos(a)*d,Y+sin(a)*d,a,()=>p('M0 -8L11 -1L0 7L-12 0Z',pick([teal,gold,red,white]),ink,1.3),U(.42,1.31))
   }
   for(let k=0;k<3;k++)cut(6,[1273,750,1164][k],[187,285,664][k],[129,117,143][k],[-.27,-.24,.34][k])
   at(978,505,-.184,()=>{
     p('M-61 16Q-274 -81 -257 -227Q-292 -111 -91 11Z',red,ink,5)
     l('M-65 34Q-312 -1 -342 65',ink,32);l('M-65 34Q-312 -1 -342 65',red,21)
     p('M84 -54Q290 -37 242 42L319 12L294 59Q169 104 85 -7Z',red,ink,5)
     p('M-118 90Q-90 127 -104 193L-33 177L-5 94L27 169L99 169Q80 122 115 82Z',wine,ink,6)
     cut(10,0,75,752,-.048)
     cut(0,0,-131,446,.128)
   })
   cut(2,716,714,158,-.34);cut(3,1192,647,173,.222);cut(5,1317,705,145,-.08)
   for(let i=0;i<6;i++)cloud(U(680,1530),U(795,877),U(.9,2.4),i%2?jade:'#247861',green)
   for(let x of [49,1391]){
     l([[x,61],[x,823]],gold,3);l([[x+6,61],[x+6,823]],ruby,4)
     for(let y of [119,802])bellPattern(x,y,1.11)
   }
   band(0,8,1440,42);band(0,847,1440,43)
   for(let x of [29,1410])cut(32,x,119,123)
   txt('武 戏   ·   三   折',127,123,31,gold,'Kai','left',gold)
   l('M119 157H478',ochre,2)
   logo(113,201,1.157)
   at(513,94,-.063,()=>{b(0,0,72,38,ruby,gold,2,1);txt('回合',36,20,25,bone,'Kai','center')})
   txt('庙会散了，少了一条红板凳。',120,418,32,bone,'Kai','left',bone)
   txt('石狮子歪了歪头，指着地底下。',120,466,32,bone,'Kai','left',bone)
   txt('地宫三层　　·　　铜铃三枚　　·　　一条命',122,792,21,'#a7c99e','Body')
   txt('T I D E P O S T',1193,817,17,bone,'Number')
 }else{
   b(35,107,1009,698,wine,ink,5,5)
   b(41,113,997,686,'#134648',gold,2.6,3)
   b(48,121,982,670,pine,ink,3,4)
   b(1056,104,350,703,ochre,ink,5,8)
   b(1062,111,338,689,paper,gold,2,4)
   for(let i=0;i<158;i++){
    let x=U(1066,1371),y=U(117,785)
    l([[x,y],[x+U(1.8,19),y+U(-2.2,2.2)]],'#b08d4730',U(.6,1.3))
   }
   for(let y of [110,800]){
    b(1043,y-5,376,15,wine,ink,3,3)
    for(let x of [1049,1400])b(x,y-7,12,19,gold,ink,2)
   }
   for(let x of [42,1036])for(let y of [116,795])bellPattern(x,y,.74)
   for(let y of [281,487])l([[1090,y],[1371,y]],'#a67138',2)
   for(let x of [35,1405])bellPattern(x,852,.61)
   l('M72 824H1365','#915a35',1.9)
   logo(48,29,.406)
   txt('地 宫',280,54,21,gold)
   for(let x of [252,456,860,1114]){l([[x,24],[x,84]],'#4b7665',2);o(x,54,3,gold,null)}
 }
 patina(14);save(title?'fair':'hall',false);thumb(title?'fair':'hall',960)
}
loadImage(path.resolve(root,'tiles.webp')).then(image=>{art=image;scenery(true);scenery(false)})
