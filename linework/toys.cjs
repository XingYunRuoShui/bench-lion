const {board,r,U,pick,ink,black,brush,bone,white,gold,ochre,ruby,red,wine,plum,melon,jade,leaf,pine,teal,sky,navy,lake,lav,grape,sin,cos,abs,min,max,round,floor,PI,atan2,TAU}=require('./ink.cjs')
const {g,p,l,e,o,b,at,mirror,radial,txt,patina,save,thumb}=board(128*8,128*5,2)
const cell=(i,draw)=>at(64+128*(i%8),64+128*floor(i/8),0,draw)
function star(x,y,s,c=bone){at(x,y,.024,()=>p('M0 -10L2 -2L8 0L2 2L0 10L-2 2L-8 0L-2 -2Z',c,null),s)}
function bell(){
 o(0,-23,12,gold,ink,4);o(0,-23,6,wine,ink,2)
 b(-8,13,16,24,ruby,ink,3,6)
 p('M-27 0Q-27 -21 0 -21Q27 -21 27 0L33 18Q4 26 -33 18Z',ochre,ink,4)
 p('M-26 0Q-26 -20 0 -20Q21 -21 22 -1L27 16Q2 21 -30 15Z',gold,null)
 p('M-31 9Q0 15 31 9L34 18Q7 26 -34 18Z',gold,ink,3)
 l('M-20 1Q-17 -12 -8 -12',bone,5)
 o(0,0,6,ink,null);l('M0 0V13',ink,4)
 p('M-21 -20 Q-28 -40 -4 -29L0 -22L19 -35L22 -18L1 -17Z',red,ink,3)
 o(0,-23,6,ruby,ink,2)
}
function head(blink=false){
 // Split lower jaw, embroidered paws, and the three painted mirrors of a southern lion.
 mirror(k=>{
   p('M21 22Q44 25 47 42L33 54L16 49L9 33Z',ruby,ink,4)
   e(31,45,15,8,bone,ink,3,-.18);l('M32 43L34 50M39 42L42 47',ochre,1.6)
 })
 p('M-36 12Q-18 53 0 56Q20 53 36 12L0 2Z',jade,ink,4)
 for(let i=0;i<9;i++){
  let x=(i-4)*6
  p([[x-5,22],[x+5,22],[x+sin(i)*6,54-abs(i-4)*3]],i%2?white:bone,ink,1.2)
 }
 mirror(k=>{
   p('M25 -33Q38 -56 57 -38Q60 -16 43 -8L36 -23Z',red,ink,3.8)
   e(44,-30,5.3,10,gold,ink,2,.47)
   p('M33 -9Q48 -15 57 -2L50 -1L60 11L50 11Q58 29 43 32L27 13Z',teal,ink,3.8)
   l('M43 -3Q51 6 43 20',sky,3)
 })
 p('M-42 -4Q-52 -34 -21 -41L-15 -47Q0 -54 15 -47L21 -41Q48 -34 42 -4L33 22Q0 43 -33 22Z',jade,ink,4)
 mirror(k=>{
   p('M17 -46Q29 -56 41 -43L35 -40L49 -27L31 -21L4 -28Z',bone,ink,3)
   l('M30 -44Q23 -45 17 -38L30 -34',gold,3.2)
   o(40,11,10,ruby,ink,2.5)
   l('M36 3Q49 7 42 16Q32 20 35 11Q36 7 40 11',gold,2)
 })
 p('M-32 11Q0 21 32 11Q30 39 0 42Q-30 39 -32 11Z',white,ink,3.3)
 p('M-30 15Q0 22 30 15Q24 35 0 35Q-24 35 -30 15Z',wine,ink,1.8)
 e(0,30,14,4.7,red,null)
 for(let i=-2;i<=2;i++)b(i*10-5,14-abs(i),9,9.8,bone,ink,1.5,2)
 mirror(k=>{
   o(22,-11,21,bone,ink,3.9)
   o(22,-11,17.5,ruby,ink,1.8)
   if(blink){e(22,-9,16,7,red,ink,2);l('M8 -10Q24 -3 36 -12',ink,4)}
   else{
    o(22,-10,14.1,white,ink,2.7);o(20,-10,10.5,ink,null)
    o(16,-14,3.8,white,null);o(24,-7,1.9,bone,null)
   }
   l('M4 -25Q20 -42 40 -28',ink,7.5);l('M6 -26Q20 -40 39 -29',bone,4)
   p('M1 8Q25 -2 36 11L27 12L40 19Q25 24 4 15Z',bone,ink,2.7)
   l('M11 12Q27 9 28 14',ochre,1.7)
 })
 p('M-14 9Q-15 -3 0 -6Q15 -3 14 9Q4 19 0 14Q-4 19 -14 9Z',red,ink,3)
 mirror(()=>e(6.4,8,3.9,2.7,wine,null,1,-.3))
 o(0,-35,14.4,ruby,ink,3.5);o(0,-35,10.6,gold,ink,2.2)
 o(0,-35,7.1,sky,ink,2);l('M-3 -35L1 -40',white,2.7)
 p('M-9 -48L0 -59L8 -48Z',red,ink,2.5)
}
cell(0,()=>head());cell(1,()=>head(true))
cell(2,()=>{
 l('M-27 19Q-69 9 -52 -17Q-41 -30 -39 -14',ink,8);l('M-27 19Q-69 9 -52 -17Q-41 -30 -39 -14',melon,3.5)
 mirror(()=>{
   e(18,34,10,6,melon,ink,3)
   o(23,-17,20,navy,ink,4);o(23,-17,13,melon,ink,2)
 })
 e(0,13,28,27,navy,ink,4)
 e(0,24,16,10,'#a2b6ac',null)
 p('M-31 -3Q-14 -28 16 -18Q34 -13 29 3Q23 21 0 26Q-34 12 -31 -3Z',lake,ink,4)
 mirror(()=>{
  e(13,0,8,10,white,ink,3,.142);o(12,1,4.6,ink,null)
  l('M6 -4L19 -13',ink,4)
  l('M9 14L38 12M8 17L34 23',bone,2)
 })
 b(-6,16,12,11,bone,ink,2,1);l('M0 18L0 26',ink,1.4)
 e(0,12,7,4.2,melon,ink,2.3)
})
cell(3,()=>{
 p('M-34 31Q-16 19 -26 5L0 -9L26 5Q17 16 32 31L14 26L8 43L-5 34L-24 45L-19 31Z',grape,ink,4)
 p('M-30 -14Q-24 -36 0 -35Q24 -33 30 -14L22 19L0 28L-22 19Z',bone,ink,4)
 mirror(()=>{
   p('M7 -26L26 -43L39 -14L22 3Z',ruby,ink,3)
   p('M2 -6L30 -18L23 3L7 6Z',ink,ink,1.6)
   e(13,-1,4,5,gold,null)
 })
 p('M0 -3L10 8L0 21L-10 8Z',gold,ink,2.6)
 o(0,-19,7,gold,ink,2)
 l('M-38 18Q-28 52 39 18',ink,7);l('M-38 18Q-28 52 39 18',gold,3.5)
 l('M-38 18L0 12L39 18',ink,2.3);p('M0 44L-10 30H10Z',red,ink,2.4)
 l('M0 15V33',bone,2.5)
})
function daemon(big){
 let base=big?wine:'#573d70',body=big?ruby:'#9f6aab',hi=big?red:lav
 mirror(()=>{
   p('M37 -6Q61 -29 43 -51Q38 -35 15 -28L10 -17Z',gold,ink,4)
   p('M22 17Q52 9 51 31L43 45L22 42L11 26Z',base,ink,4)
   for(let i=0;i<3;i++)e(29+i*7,39,3.6,6,bone,ink,1.74)
 })
 p('M-38 9L-41 -17L-23 -31L0 -28L23 -31L41 -17L38 9L28 33L0 44L-28 33Z',body,ink,4)
 if(big){
   p('M-29 -25L-34 -44L-14 -36L0 -55L14 -36L34 -44L29 -25L0 -16Z',gold,ink,3)
   o(0,-34,6,ruby,ink,2);star(0,-34,.5)
 }
 mirror(()=>{
  p('M2 -6L33 -16L26 6L7 4Z',bone,ink,3.5)
  o(14,-2,6,ink,null);o(14,-2,2,ruby,null)
  l('M1 -9Q11 -6 34 -21',ink,6)
  l('M4 -11L27 -21',hi,2.9)
  l('M32 9L25 14M35 16L30 19',base,3)
 })
 p('M-21 16L-10 9H10L21 16L18 33L0 37L-18 33Z',ink,ink,2)
 mirror(()=>{
  p('M10 15L22 13L15 30Z',white,ink,1.9);p('M23 29L34 34L24 16Z',gold,ink,2)
 })
 e(0,30,9,4,red,null)
 e(0,10,11,6,base,ink,3)
}
cell(4,()=>daemon(false));cell(5,()=>daemon(true))
cell(6,()=>bell())
cell(7,()=>{
 e(0,19,34,15,ochre,ink,4)
 p('M-32 14Q-32 -8 -15 -14L-21 -21L-12 -21L-12 -27L-6 -23L0 -30L7 -24L16 -30L14 -21L22 -23L16 -14Q35 -8 34 14Q22 32 0 29Q-23 31 -32 14Z',bone,ink,4)
 l('M-20 8Q-17 -9 -9 -12M12 -10Q19 -7 20 1M-9 -18Q0 -11 12 -19',ochre,2.6)
 o(0,6,7,ruby,null);star(1,5,.4)
})
function gate(open){
 p('M-40 35L-40 -21Q-31 -45 0 -45Q32 -45 40 -21L40 35Z',ochre,ink,4)
 p('M-31 35L-31 -22Q-17 -38 0 -38Q17 -38 31 -22L31 35Z',open?pine:wine,ink,4)
 mirror(()=>{
  b(28,-23,12,64,ruby,ink,2.4);b(26,28,17,10,gold,ink,2)
  o(33,-14,4,gold,ink,1.5)
 })
 p('M-51 -25L-32 -45L0 -51L32 -45L51 -25L0 -30Z',ruby,ink,3.5)
 l('M-47 -28L0 -33L47 -28',gold,3)
 if(!open){
  l('M0 -30V35',ink,3)
  mirror(()=>o(13,0,6,gold,ink,2.5))
  l('M-11 19L-11 10A11 11 0 0 1 11 10L11 19',ink,8)
  b(-15,13,30,22,gold,ink,3,3);o(0,23,4,ink,null)
 }else{
  p('M-23 -1L0 -23L23 -1L9 -3L9 16H-9V-3Z',sky,ink,2.5)
  for(let i=0;i<3;i++)b(-25-i*6,17+i*8,50+i*12,8,teal,ink,2)
 }
}
cell(8,()=>gate(false));cell(9,()=>gate(true))
cell(10,()=>{
 for(let k of [-1,1]){
  b(31*k-5,-1,10,25,wine,ink,2,1)
  b(31*k-7,17,14,5,gold,ink,1.4)
 }
 b(-58,-10,116,21,wine,ink,3,2);b(-58,-14,116,18,red,ink,3,2)
 b(-48,-11,96,12,ruby,null,0)
 for(let i=-2;i<=2;i++){
   at(i*18,-5,PI/4,()=>b(-3,-3,6,6,gold,null,0))
 }
 mirror(()=>{
  b(45,-13,7,16,gold,ink,1.6)
  l('M39 -11L33 -11M38 7L28 7',bone,1.2)
 })
})
cell(11,()=>{p('M0 42C-74 0 -22 -40 0 -16C22 -40 74 0 0 42Z',ruby,ink,4);l('M-24 -3Q-24 -15 -14 -14',bone,5)})
cell(12,()=>{p('M0 42C-74 0 -22 -40 0 -16C22 -40 74 0 0 42Z',navy,ink,4)})
cell(13,()=>{p('M-40 0L-17 -5L-28 -26L-6 -15L0 -43L8 -16L38 -30L21 -5L49 2L19 9L30 34L3 18L-12 42L-14 14L-46 20L-20 5Z',gold,ruby,3);star(0,0,2.4,white)})
cell(14,()=>{p('M-28 -24L0 -39L28 -24V8Q26 27 0 43Q-26 27 -28 8Z',teal,bone,5);l('M-14 1L-3 15L16 -11',ink,7)})
cell(15,()=>{o(0,0,36,gold,ink,5);o(0,0,29,null,ochre,3);b(-12,-12,24,24,ink,ochre,3);mirror(()=>l('M18 -6V5',bone,4))})
// Low walls in blue-glazed courses, each pillar is a separate tile.
for(let i=0;i<8;i++)cell(16+i,()=>{
 const high=['#477476','#4d7976','#436c73','#477573','#485f67','#345765','#4e7982','#52797e'][i]
 b(-63,-61,126,126,'#122e39',ink,3,4)
 b(-62,-63,124,106,'#22505b',ink,2.5,4)
 l('M-54 46V57M51 46V57M-45 50H39',lake,3.6)
 b(-62,-63,124,96,high,ink,3.6,7)
 l('M-55 24V-50Q-55 -56 -45 -56H49','#8cafa0',3.5)
 l('M54 -46V26H-47','#214858',4)
 if(i%3==0){
  b(-41,-46,82,65,null,navy,3,4)
  at(0,-13,0,()=>{radial(4,0,0,0,()=>l('M3 -1H27V-16H14V-8','#1a4550',5))})
 }else{
  l(i%2?'M-45 -61L-16 -35L-28 -24L-17 -17':'M27 32L21 7L34 -10',navy,3.6)
 }
 for(let k=0;k<25;k++)e(U(-53,53),U(-49,21),U(.8,3),U(1,2),pick(['#162c3470','#c1d2ad40']),null)
})
for(let i=0;i<8;i++)cell(24+i,()=>{
 let base=['#9eb89c','#adc3a3','#a7b696','#a6c4aa','#96b8a4','#a6bfa1','#a6b897','#aac4ab'][i]
 b(-64,-64,128,128,navy,null)
 b(-63,-63,126,126,'#679082',null,1,7);b(-62,-63,124,119,base,null,1,6)
 l('M-58 44V-50Q-58 -58 -47 -58H55','#cad2aa',2.3)
 if(i%3==2){
  l('M-19 -63L-12 -45L1 -40L10 -27M-13 -46L-25 -37','#577b72',2.5)
  l('M35 63L42 42L55 32','#6f9481',3)
 }
 if(i==4||i==6){
  let col='#789984'
  o(0,0,35,null,col,3.4);o(0,0,28,null,col,2.4)
  radial(4,0,0,0,()=>l('M4 3H19L17 -9H9V-3',col,3.6))
 }
 for(let j=0;j<67;j++)e(U(-56,54),U(-53,49),U(.4,2),U(.5,2),pick(['#42655440','#ddedbc74']),null)
})
cell(32,()=>{
 l('M0 -61V-26M-11 26L-13 52M-5 28V59M4 33V60M8 31L13 52',gold,4)
 e(0,-4,34,39,ruby,ink,4);e(0,-4,21,38,red,ink,2);e(0,-4,10,34,'#ff9651',null)
 b(-20,-44,40,9,gold,ink,2,2);b(-18,29,36,9,gold,ink,2,2)
 o(0,-4,12,gold,ink,2)
 at(0,-4,PI/4,()=>b(-5,-5,10,10,wine,null))
})
for(let i=0;i<6;i++)cell(33+i,()=>{
 let tint=[red,ruby,melon,gold,teal,'#da7389'][i]
 radial(8,0,0,35,()=>p('M15 0L2 12L-8 4V-4L2 -12Z',tint,ink,2),PI/8)
 o(0,0,36,tint,ink,3);o(0,0,30,bone,ink,3)
 at(0,0,0,()=>{
  if(i==0){p('M0 30C-50 0 -16 -31 0 -12C16 -31 51 0 0 30Z',red,ink,3);l('M0 -5V11M-8 3H8',bone,4)}
  if(i==1)at(0,0,-.59,()=>{b(-30,-11,60,22,ruby,ink,2);for(let x of [-19,19])b(x-4,-11,8,22,gold,ink,1);star(0,0,.85)})
  if(i==2){p('M-19 -26Q3 -10 7 -26Q22 -30 22 -15L16 -4L-5 -8Z',leaf,ink,2);p('M-12 -8Q18 -18 17 1L-20 28Z',red,ink,3);l('M-9 1L-4 6M-14 10L-9 14',gold,2)}
  if(i==3){l('M-25 2Q-11 -19 10 -11Q23 -7 23 15',ink,6);p('M-28 6L-16 -16L-6 1Z',red,ink,2);l('M-16 17H22',ochre,6)}
  if(i==4)head()
  if(i==5){for(let j=-1;j<=1;j++)p([[-8+j*12,-22],[-2+j*12,-10],[7+j*12,22],[-3+j*12,8]],red,ink,2)}
 },i==4?.446:.883)
})
cell(39,()=>{radial(6,0,0,18,()=>e(1,0,16,8,ruby,ink,2.4));o(0,0,12,gold,ink,2);o(0,0,6,red,null)})
patina(9);save('tiles',false);thumb('tiles',960)
