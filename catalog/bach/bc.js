/* Letters become tones, and tones become a piece. The same rules as in bach.c, tone for tone. Dr.B & Dr.C, December 30, 2026 */
const I=Math.trunc;
/* German names of the tones: B is our B flat, H is our B, S is E flat. All other letters go on in rows of seven */
export const LT={A:9,B:10,C:0,D:2,E:4,F:5,G:7,H:11,S:3},pc=c=>LT[c]??[9,11,0,2,4,5,7][(c.charCodeAt(0)-65)%7];
export const clean=s=>String(s).toUpperCase().normalize('NFD').replace(/[^A-Z]/g,'').slice(0,12);
export function motif(s){let p=70;return[...clean(s)].map((c,i)=>{let k=60+pc(c);while(k-p>6)k-=12;while(p-k>6)k+=12;if(!i)p=70;p=k;return k})}
export const SEQ=['The name, again and again','Four mirrors in turn','All orders, like bells','The order of Hénon','It slowly forgets'],RH=[[1],[3,1],[2,1,1],[1,1,2],[1,2,1],[4,1,1,2]],RN=['all the same','long, short','long, short, short','short, short, long','short, long, short','one very long'],FM=['','upside down','backward','backward and upside down'];
export const MAJ=[0,2,4,5,7,9,11],MIN=[0,2,3,5,7,8,10];
/* v = {on, seq, oct, u, rh, at, tr, gap, fit}; S = {name, bars, root, min, end, V}. Times in sixteenths. Gives {v, t, d, k, l: which letter, f: form, r: round} */
export function gen(S){const m=motif(S.name),n=m.length,T=S.bars*16,sc=S.min?MIN:MAJ,N=[];if(!n)return N;S.V.forEach((v,vi)=>{if(!v.on)return;const o=[...m.keys()],dir=o.map(()=>-1);let t=v.at,c=0,r=0,x=0,y=0,q=7919*(vi+1)+17;const rn=()=>(q=q*16807%2147483647)/2147483647;rn();
 while(t<T&&r<4000){let form=0,sh=v.tr*r%12;if(sh>6)sh-=12;if(sh<-6)sh+=12;if(v.seq===1)form=r%4;if(v.seq===3){form=Math.max(0,Math.min(3,I((x+1.3)/2.6*4)));sh=[0,5,-5,7,3,-4][Math.max(0,Math.min(5,I((y+.39)/.78*6)))];const z=y+1-1.4*x*x;y=.3*x;x=z}
  for(let i=0;i<n;i++){const j=form>=2?n-1-i:i,l=o[j];let k=m[l];if(form%2)k=2*m[0]-k;k+=v.oct+sh;if(v.fit)for(let d=0;d<3;d++){if(sc.includes((k+d-S.root+120)%12)){k+=d;break}if(sc.includes((k-d-S.root+120)%12)){k-=d;break}}while(k>98)k-=12;while(k<28)k+=12;let d=v.u*RH[v.rh][c%RH[v.rh].length];c++;if(t<T)N.push({v:vi,t,d:Math.min(d,T-t),k,l,f:form,r});t+=d}
  t+=v.gap;r++;
  if(v.seq===2){/* the next change: the largest letter that can still move changes places with its neighbor */let a=-1;for(let i=0;i<n;i++){const j=i+dir[i];if(j>=0&&j<n&&o[i]>o[j]&&(a<0||o[i]>o[a]))a=i}if(a<0){for(let i=0;i<n;i++){o[i]=i;dir[i]=-1}}else{const b=a+dir[a],w=o[a];[o[a],o[b]]=[o[b],o[a]];[dir[a],dir[b]]=[dir[b],dir[a]];for(let i=0;i<n;i++)if(o[i]>w)dir[i]=-dir[i]}}
  if(v.seq===4&&rn()<.4&&n>1){const a=I(rn()*n),b=(a+1)%n;[o[a],o[b]]=[o[b],o[a]]}}});
 if(S.end)S.V.forEach((v,vi)=>{if(!v.on)return;let k=S.root+[0,4,7,0][vi]+60,g=m[0]+v.oct;while(k-g>6)k-=12;while(g-k>6)k+=12;while(k<28)k+=12;while(k>98)k-=12;N.push({v:vi,t:T,d:16,k,l:-1,f:0,r:-1})});
 return N.sort((a,b)=>a.t-b.t||a.v-b.v)}
