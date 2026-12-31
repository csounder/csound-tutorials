/* Decks of cards, all of them our own. Steps: hertz * 511 / 20000 */
const st=k=>+(440*2**((k-69)/12)*.02555).toFixed(3),n2=x=>String(+x.toFixed(3)),dur=d=>+(.02555/d).toFixed(5);
const rn=s=>()=>(s=s*16807%2147483647)/2147483647;
const LV=850,card=(t,i,d,...p)=>`NOT ${n2(t)} ${i} ${n2(d)} ${p.join(' ')} ;`;
export const DECKS={
first(){const N=[[0,60,.5],[.5,64,.5],[1,67,.5],[1.5,72,1],[2.5,71,.5],[3,67,.5],[3.5,64,.5],[4,65,1.5],[5.5,62,.5],[6,60,2]];return['A first deck',`COM An oscillator, and a second one that opens and closes it ;
INS 0 1 ;
OSC P5 P7 B2 F1 P30 ;
OSC B2 P6 B2 F2 P29 ;
OUT B2 B1 ;
END ;
COM F1 is the loudness from beginning to end, F2 the wave ;
GEN 0 1 1 0 0 1 25 .5 200 0 511 ;
GEN 0 2 2 1 .4 .25 .15 .08 5 ;
COM time, instrument, length, loudness, pitch, 1/length ;
${N.map(([t,k,d])=>card(t,1,d,1000,st(k),dur(d))).join('\n')}
TER 8.5 ;`]},
page45(){const N=[[0,.4,57,120],[.5,.2,57,180],[.75,.2,57,260],[1,.4,60,380],[1.5,.4,57,540],[2,.9,64,620],[3,.4,63,540],[3.5,.4,60,380],[4,.2,57,260],[4.25,.2,55,260],[4.5,.4,57,380],[5,.4,60,540],[5.5,.4,62,620],[6,1.9,69,700]];return['As on page 45',`COM The smallest instrument of the book: one oscillator, and nothing else ;
INS 0 1 ;
OSC P5 P6 B2 F2 P30 ;
OUT B2 B1 ;
END ;
GEN 0 1 2 0 0 .9 50 .9 205 -.9 306 -.9 461 0 511 ;
COM P5 the loudness, P6 the pitch. Nobody opens or closes the tones ;
${N.map(([t,d,k,a])=>`NOT ${n2(t)} 1 ${d} ${a} ${st(k)} ;`).join('\n')}
TER 8 ;`]},
silver(){return['The Silver Scale (Guttman, 1957), a reconstruction',`COM Newman Guttman: The Silver Scale, May 1957 ;
COM A RECONSTRUCTION, measured from a recording, December 2026 ;
COM His own cards, for the program Music I, are not known to us ;
INS 0 1 ;
OSC P5 P6 B2 F1 P30 ;
OUT B2 B1 ;
END ;
GEN 0 2 1 1 .008 .028 3 ;
NOT 0 1 0.25 492.1 6.685 ;
NOT 0.25 1 0.125 252.1 7.949 ;
NOT 0.375 1 0.125 204.4 9.453 ;
NOT 0.5 1 0.375 272.4 11.242 ;
NOT 1 1 0.375 446.2 7.503 ;
NOT 1.375 1 0.125 286.9 7.082 ;
NOT 1.5 1 0.375 222 12.619 ;
NOT 2 1 0.125 728 4.211 ;
NOT 2.125 1 0.125 485.8 3.752 ;
NOT 2.25 1 0.125 218.7 8.923 ;
NOT 2.375 1 0.125 60.5 20.031 ;
NOT 2.5 1 0.375 281.6 10.611 ;
NOT 3 1 0.25 117.9 10.611 ;
NOT 3.25 1 0.25 100.1 8.923 ;
NOT 3.5 1 0.25 165.4 10.015 ;
NOT 3.75 1 0.25 110.9 8.422 ;
NOT 4 1 0.25 1176.6 4.211 ;
NOT 4.25 1 0.125 836.4 3.752 ;
NOT 4.375 1 0.125 416.2 8.923 ;
NOT 4.5 1 0.375 224.4 20.031 ;
NOT 5 1 0.375 112.6 7.503 ;
NOT 5.375 1 0.125 57.4 7.949 ;
NOT 5.5 1 0.5 51.3 12.619 ;
NOT 6 1 0.25 1382.9 4.211 ;
NOT 6.25 1 0.125 879.8 5.955 ;
NOT 6.375 1 0.125 747.3 8.923 ;
NOT 6.5 1 0.375 388.3 20.031 ;
NOT 7 1 0.25 293.3 10.611 ;
NOT 7.25 1 0.25 111.8 10.611 ;
NOT 7.5 1 0.25 303.8 10.015 ;
NOT 7.75 1 0.25 181.3 10.015 ;
NOT 8 1 0.25 28.2 6.685 ;
NOT 8.25 1 0.125 92.6 7.949 ;
NOT 8.375 1 0.125 275.9 9.453 ;
NOT 8.5 1 0.375 788.3 11.242 ;
NOT 9 1 0.49 541.9 13.369 ;
NOT 9.5 1 0.49 181.5 13.369 ;
NOT 10 1 0.49 44 13.369 ;
NOT 10.5 1 0.49 14.5 13.369 ;
NOT 11 1 0.49 164.3 12.619 ;
NOT 11.5 1 0.49 28.6 12.619 ;
NOT 12 1 0.49 12.5 12.619 ;
NOT 12.5 1 0.49 6.6 12.619 ;
NOT 13 1 0.49 779.2 9.77 ;
NOT 13.5 1 0.49 754.2 9.77 ;
NOT 14 1 0.49 295.9 20.031 ;
NOT 14.5 1 0.49 297.9 20.031 ;
NOT 15 1 2.7 354.6 13.369 ;
TER 18 ;`]},
risset(){return['Endless glissando (Risset, catalog no. 513)',`COM Jean-Claude Risset: An Introductory Catalogue of ;
COM Computer Synthesized Sounds, Bell Laboratories, 1969, no. 513 ;
COM ENDLESS GLISSANDI. CYCLE DURATION 120 S, 10 COMPONENTS ;
INS 0 1 ;
IOS P5 P7 B3 F2 P8 ;
IOS P6 P7 B4 F3 P9 ;
IOS B3 B4 B5 F1 P25 ;
OUT B5 B1 ;
END ;
COM SV2 lets the computer turn hertz and seconds into steps ;
SV2 0 10 2 6 -7 ;
SIA 0 4 10000 ;
GEN 0 2 1 512 1 1 ;
GEN 0 7 2 0 ;
GEN 0 7 3 -10 ;
${Array.from({length:10},(_,i)=>`NOT 0 1 14 ${LV} 3900 120 ${n2(i*51.1)} ${n2(i*51.1)} ;`).join('\n')}
TER 16 ;`]},
two(){return['One wave turns into another',`COM Two oscillators have the same pitch. One fades, the other comes ;
INS 0 1 ;
OSC P5 P8 B2 F3 P30 ;
OSC P6 P8 B3 F4 P29 ;
OSC B2 P7 B2 F1 P28 ;
OSC B3 P7 B3 F2 P27 ;
AD2 B2 B3 B2 ;
OUT B2 B1 ;
END ;
GEN 0 2 1 1 1 ;
GEN 0 1 2 0 0 .9 40 .9 215 -.9 296 -.9 471 0 511 ;
GEN 0 1 3 1 0 0 511 ;
GEN 0 1 4 0 0 1 480 0 511 ;
${[[0,48,4],[1,55,4],[2,64,4],[5,45,4],[6,52,4],[7,60,4],[10,43,5],[11,50,5],[12,59,5],[13,67,5]].map(([t,k,d])=>card(t,1,d,330,270,st(k),dur(d))).join('\n')}
TER 18.5 ;`]},
bells(){const N=[[0,50],[1.6,57],[2.4,62],[4.4,53],[6,60],[6.8,65],[8.8,45],[9,69],[10.6,64],[12.2,50]];return['Bells of numbers',`COM Four partials, and none of them stands in a simple proportion ;
INS 0 1 ;
OSC P5 P9 B2 F1 P30 ;
OSC B2 P10 B2 F2 P29 ;
OSC P6 P9 B3 F1 P28 ;
OSC B3 P11 B3 F2 P27 ;
OSC P7 P9 B4 F1 P26 ;
OSC B4 P12 B4 F2 P25 ;
OSC P8 P9 B5 F1 P24 ;
OSC B5 P13 B5 F2 P23 ;
AD4 B2 B3 B4 B5 B2 ;
OUT B2 B1 ;
END ;
GEN 0 1 1 0 0 1 2 .5 40 .22 130 .07 280 0 511 ;
GEN 0 2 2 1 1 ;
${N.map(([t,k])=>card(t,1,5,300,260,180,110,dur(5),...[.56,1.19,2.02,3.41].map(r=>+(st(k+12)*r).toFixed(3)))).join('\n')}
TER 17.5 ;`]},
fm(){const N=[[0,38,3,1,8],[1.5,45,2,1,6],[3,53,3,1.41,9],[4.5,50,3,1,3],[6,57,2,2,5],[7,62,3,1.41,7],[8.5,38,5,1,9],[10,65,4,3.5,4]];return['One oscillator shakes another',`COM Frequency modulation. The first oscillator moves the second one ;
INS 0 1 ;
ENV P5 F2 B4 P8 P8 P8 P30 ;
ENV P7 F3 B5 P8 P8 P8 P29 ;
OSC B5 P9 B3 F1 P28 ;
AD2 B3 P6 B3 ;
OSC B4 B3 B2 F1 P27 ;
OUT B2 B1 ;
END ;
GEN 0 2 1 1 1 ;
GEN 0 1 2 0 0 1 12 .55 150 0 511 ;
GEN 0 1 3 1 0 .35 150 0 511 ;
COM P6 the tone, P7 how far it is moved, P9 how often ;
${N.map(([t,k,d,r,i])=>card(t,1,d,560,st(k),+(st(k)*r*i*.5).toFixed(2),dur(d),+(st(k)*r).toFixed(3))).join('\n')}
TER 14.5 ;`]},
filter(){const R=20000,C=(F,D)=>[2*Math.exp(-2*Math.PI*D/R)*Math.cos(2*Math.PI*F/R),Math.exp(-4*Math.PI*D/R)],gain=([a,b],f)=>{let s=0;for(let k=1;k*f<9500;k++){const w=2*Math.PI*k*f/R,x=1-a*Math.cos(w)+b*Math.cos(2*w),y=a*Math.sin(w)-b*Math.sin(2*w);s+=(.6366/k)**2/(x*x+y*y)/2}return Math.sqrt(s)};
const V={ah:[700,1150],ee:[290,2200],oh:[480,820],oo:[310,700],eh:[530,1800]},N=[[0,43,2,'oo'],[2,43,2,'oh'],[4,46,2,'ah'],[6,48,2,'eh'],[8,50,2,'ee'],[10,46,2,'ah'],[12,41,1.5,'oh'],[13.5,43,4,'oo'],[13.5,50,4,'ah']];
return['The filter sings',`COM FLT, the filter. Two of them turn a sawtooth into a vowel ;
INS 0 1 ;
OSC P5 P7 B2 F1 P30 ;
FLT B2 B3 P8 P9 P29 P28 ;
OSC P6 P7 B4 F1 P27 ;
FLT B4 B5 P10 P11 P26 P25 ;
AD2 B3 B5 B3 ;
OSC P13 P12 B6 F2 P24 ;
MLT B3 B6 B2 ;
OUT B2 B1 ;
END ;
GEN 0 1 1 1 0 -1 511 ;
GEN 0 1 2 0 0 1 30 .7 380 0 511 ;
COM P8 and P9, P10 and P11 say where each filter lets something through ;
${N.map(([t,k,d,v])=>{const f=440*2**((k-69)/12),a=C(V[v][0],35),b=C(V[v][1],55);return card(t,1,d,+(260/gain(a,f)).toFixed(2),+(130/gain(b,f)).toFixed(2),st(k),...[...a,...b].map(x=>+x.toFixed(5)),dur(d),1)}).join('\n')}
TER 18 ;`]},
wind(){return['Wind and one bell',`COM Random values make a tone rough, until it becomes noise ;
INS 0 1 ;
RAN P6 P7 B3 P30 P29 P28 ;
AD2 B3 P8 B3 ;
OSC P5 P9 B4 F1 P27 ;
OSC B4 B3 B2 F2 P26 ;
OUT B2 B1 ;
END ;
INS 0 2 ;
OSC P5 P7 B2 F3 P30 ;
OSC B2 P6 B2 F2 P29 ;
OUT B2 B1 ;
END ;
GEN 0 1 1 0 0 1 200 .6 330 0 511 ;
GEN 0 2 2 1 1 ;
GEN 0 1 3 0 0 1 3 .3 90 0 511 ;
COM P6 how far, P7 how fast, P8 around which pitch ;
${[[0,7,8,40,20],[4,6,5,60,34],[8,8,12,30,14],[13,7,20,90,48],[17,8,6,25,11]].map(([t,d,a,q,c])=>card(t,1,d,520,a,q,c,dur(d))).join('\n')}
${[[3,74],[7.5,81],[8,69],[14,74],[19,62],[21,86]].map(([t,k])=>card(t,2,4,420,st(k),dur(4))).join('\n')}
TER 26 ;`]},
chance(){const r=rn(77);return['The machine throws dice',`COM RAH holds a random value for a while. Here it plays melodies ;
INS 0 1 ;
RAH P6 P7 B3 P30 P29 ;
AD2 B3 P8 B3 ;
OSC P5 P9 B4 F1 P28 ;
OSC B4 B3 B2 F2 P27 ;
OSC B2 P7 B2 F3 P26 ;
OUT B2 B1 ;
END ;
GEN 0 1 1 0 0 1 30 1 400 0 511 ;
GEN 0 2 2 1 .3 .1 3 ;
GEN 0 1 3 0 0 1 10 .35 120 0 511 ;
COM P7 how many tones in a second: 511 is 20000 of them ;
${[[0,8,14,.0767,26],[3,8,7,.1533,13],[6,9,28,.0511,40],[9,8,5,.2044,60],[13,8,3,.0767,9]].map(([t,d,a,q,c])=>card(t,1,d,620,a,q,c,dur(d))).join('\n')}
TER 22 ;`]},
tempo(){const M=[60,62,67,65,63,60,58,55],a=[];for(let r=0;r<4;r++)M.forEach((k,i)=>{a.push(card(r*8+i,1,1,620,st(k+(r===2?12:0)),.02555));if(i%2===0)a.push(card(r*8+i,1,2,480,st(M[(i+4)%8]-12),.01278))});return['The metronome',`COM SV2 stores a metronome. The beats stay, and time bends ;
INS 0 1 ;
OSC P5 P7 B2 F1 P30 ;
OSC B2 P6 B2 F2 P29 ;
OUT B2 B1 ;
END ;
GEN 0 1 1 0 0 1 10 .4 150 0 511 ;
GEN 0 2 2 1 .1 .33 .05 .2 5 ;
COM at beat 0 tempo 80, at beat 20 tempo 300, at beat 32 tempo 60 ;
SV2 0 2 30 ;
SV2 0 30 0 80 20 300 32 60 40 60 ;
${a.join('\n')}
TER 34 ;`]}};
export const deck=t=>'COM My instrument ;\nINS 0 1 ;\nOSC P5 P7 B2 F1 P30 ;\nOSC B2 P6 B2 F2 P29 ;\nOUT B2 B1 ;\nEND ;\nGEN 0 1 1 0 0 1 25 .5 200 0 511 ;\nGEN 0 2 2 1 .4 .25 .15 .08 5 ;\nNOT 0 1 1 1000 6.685 .02555 ;\nTER 2 ;';
export{st,dur,card,n2};
