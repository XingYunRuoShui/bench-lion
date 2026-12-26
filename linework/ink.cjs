const fs=require('node:fs'),path=require('node:path')
const {createCanvas,Path2D,GlobalFonts,loadImage}=require('@napi-rs/canvas')
const root=path.resolve(__dirname,'./my_prints')
fs.mkdirSync(root,{recursive:true})
for(const [name,file] of Object.entries({Kai:'simkai.ttf',Body:'msyhbd.ttc',Black:'simhei.ttf',Number:'consolab.ttf'})){
 GlobalFonts.registerFromPath(path.resolve('C:/Windows/Fonts',file),name)
}
const {sin,cos,abs,min,max,round,floor,PI,atan2}=Math,TAU=2*PI
let z=75121029
function r(){z=(Math.imul(z,1664525)+1013904223)>>>0;return z/4294967296}
const U=(a,b)=>a+(b-a)*r(),pick=q=>q[floor(q.length*r())]
const ink='#161d29',black='#10171f',brush='#25222a',bone='#fff1c8',white='#fffdec',gold='#ffc24a',ochre='#a85628',ruby='#d83a28',red='#f45531',wine='#88262d',plum='#432331',melon='#ff9772',jade='#008777',leaf='#91ca72',pine='#085156',teal='#41cc9a',sky='#8eeacf',navy='#1c4650',lake='#3f7481',lav='#e9ccdd',grape='#7e5089'
function board(w,h,d=2){
 const c=createCanvas(w*d,h*d),g=c.getContext('2d')
 g.scale(d,d);g.lineJoin='round';g.lineCap='round'
 function p(q,f,o=ink,t=2.5){
  let a
  if(typeof q==='string')a=new Path2D(q)
  else if(Array.isArray(q)){a=new Path2D();q.forEach(([x,y],i)=>i?a.lineTo(x,y):a.moveTo(x,y));if(f)a.closePath()}
  else a=q
  if(f){g.fillStyle=f;g.fill(a)}
  if(o){g.strokeStyle=o;g.lineWidth=t;g.stroke(a)}
  return a
 }
 function l(q,o=ink,t=2.5){p(q,null,o,t)}
 function e(x,y,a,b,f,o=ink,t=2.5,r=0){let q=new Path2D();q.ellipse(x,y,a,b,r,0,TAU);return p(q,f,o,t)}
 const o=(x,y,a,f,co=ink,t=2.5)=>e(x,y,a,a,f,co,t)
 function b(x,y,w,h,f,co=ink,t=2.5,rr=0){let q=new Path2D();q.roundRect(x,y,w,h,rr);return p(q,f,co,t)}
 function at(x,y,r,fn,sx=1,sy=sx){g.save();g.translate(x,y);g.rotate(r);g.scale(sx,sy);fn();g.restore()}
 function mirror(fn){for(const k of [-1,1])at(0,0,0,()=>fn(k),k,1)}
 function radial(n,x,y,dist,fn,rot=0){for(let i=0;i<n;i++){let a=TAU*i/n+rot;at(x+cos(a)*dist,y+sin(a)*dist,a,()=>fn(i))}}
 function txt(a,x,y,size,c,font='Body',align='left',line=null,maxW=0){
   g.font=size+'px "'+font+'"';g.textBaseline='middle';g.textAlign=align;g.fillStyle=c
   if(line){g.strokeStyle=line;g.lineWidth=size*.044;g.strokeText(a,x,y)}
   if(maxW)g.fillText(a,x,y,maxW);else g.fillText(a,x,y)
 }
 function patina(strength=9){
   let px=g.getImageData(0,0,c.width,c.height),s=px.data
   for(let i=0;i<s.length;i+=4){
    if(s[i+3]<40)continue
    let v=(r()+r()-.983)*strength;s[i]+=v;s[i+1]+=v;s[i+2]+=v
   }
   g.putImageData(px,0,0)
 }
 function save(name,lossless=true){fs.writeFileSync(path.join(root,name+(lossless?'.png':'.webp')),lossless?c.toBuffer('image/png'):c.toBuffer('image/webp',96))}
 function thumb(name,ww=w){let cc=createCanvas(ww,Math.round(ww*h/w));cc.getContext('2d').drawImage(c,0,0,ww,cc.height);fs.writeFileSync(path.resolve(__dirname,'./my_prints/'+name+'.png'),cc.toBuffer('image/png'))}
 return {c,g,p,l,e,o,b,at,mirror,radial,txt,patina,save,thumb}
}
module.exports={fs,path,root,board,r,U,pick,ink,black,brush,bone,white,gold,ochre,ruby,red,wine,plum,melon,jade,leaf,pine,teal,sky,navy,lake,lav,grape,sin,cos,abs,min,max,round,floor,PI,atan2,TAU,loadImage,Path2D}
