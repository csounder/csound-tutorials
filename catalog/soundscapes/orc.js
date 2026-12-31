/* Csound Soundscapes: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right. Dr.B & Dr.C, December 30, 2026 */
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
giDrop ftgen 0, 0, 4097, 7, 0, 1024, 1, 2049, 1, 1024, 0     ; the shape of a grain: a quarter up, a half, a quarter down
giSoft ftgen 0, 0, 4097, 20, 2
opcode Col, k, iik                                ; reads one column of a drawn table, and connects the points
 itab, icol, kx xin
 iw    = 7
 k0    = floor(kx)
 ka    tablekt k0*iw+icol, itab
 kb    tablekt min(k0+1, ftlen(itab)/iw-1)*iw+icol, itab
       xout ka+(kb-ka)*(kx-k0)
endop
opcode Clock, akk, kki                            ; the clock of one stream: seconds since the last grain began, and a signal for the next one
 kdur, kdel, iseed xin
 aramp init 0
 kn    init 0
 kel   init iseed
 knew  init 1
 while kn < ksmps do                              ; only once: a small ramp over one control period
       vaset kn/sr, kn, aramp
  kn   = kn+1
 od
 knew  = 0
 kel   = kel+1/kr
 if kel >= kdur+kdel+1/kr then
  kel  = kel-(kdur+kdel+1/kr)
  kel  = (kel > 1/kr ? 0 : kel)
  knew = 1
 endif
 ael   = kel+aramp-1/kr
       xout ael, knew, kel
endop
opcode Stream, aa, kkkkkkki                       ; one of the 19 streams: Hz, spread, ms, spread of ms, delay, how many streams, index of the FM, which stream
 kf, kw, kd, kdr, kdel, kv, kx, istm xin
 kfr   init i(kf)
 kdur  init .02
 kon   init 0
 kpan  init .5
 ael, knew, kel Clock kdur, kdel*.001, istm*.0137
 if knew == 1 then                                ; a new grain: throw the dice for it
  kfr  = limit(kf*2^(kw*random:k(-1, 1)/12), 25, 12000)
  kdur = max(2, kd+kdr*random:k(0, 1))*.001
  kon  = limit(kv-istm, 0, 1)
  kpan = random:k(0, 1)
 endif
 awin  tablei limit(ael/kdur, 0, 1), giDrop, 1
 a1    foscili 1, kfr, 1, 1.4, kx*k(awin), giSine, frac(sin(istm*12.9898+1)*437.58+9)
 a1    = a1*awin*kon*(260/max(110, kfr))^.25
       xout a1*sqrt(1-kpan), a1*sqrt(kpan)
endop
opcode Moment, aa, kkkkkkii                       ; one of the 12 streams that stretch: where (seconds), half-tones, scatter, ms, string, on, table, which stream
 kpos, ktr, ksc, kd, kstr, kon, itab, istm xin
 isec  = ftlen(itab)/ftsr(itab)
 kst   init 0
 ksp   init 1
 kdur  init .05
 kpan  init .5
 kup   init 0
 ael, knew, kel Clock kdur, 0, istm*.021
 if knew == 1 then
  kst  = kpos+ksc*random:k(-1, 1)
  kst  wrap kst, 0, isec
  ksp  = 2^(ktr/12)
  kdur = max(4, kd*random:k(.8, 1.2))*.001
  kpan = random:k(0, 1)
  kup  = kon
 endif
 awin  tablei limit(ael/kdur, 0, 1), giSoft, 1
 a1    tablei wrap(kst+limit(ael, 0, 9)*ksp, 0, isec)*ftsr(itab), itab
 a1    = a1*awin*kup
 if kstr > .001 then                              ; the string: a resonator that rings along
  as   streson a1, 110*2^(ktr/12), .975
  a1   = a1*(1-kstr*.6)+dcblock2(as)*kstr*.22
 endif
       xout a1*sqrt(1-kpan), a1*sqrt(kpan)
endop`;
export const FILES={waves:[401,'scape-waves.wav'],bell:[402,'scape-bell.wav'],horn:[403,'scape-horn.wav'],brook:[404,'scape-brook.wav'],birds:[405,'scape-birds.wav'],crickets:[406,'scape-crickets.wav'],wind:[407,'scape-wind.wav'],voice:[408,'scape-voice.wav'],own:[409,'scape-own.wav']};
export const ft=k=>`gi${k[0].toUpperCase()+k.slice(1)} ftgen ${FILES[k][0]}, 0, 0, 1, "${FILES[k][1]}", 0, 0, 1`;
const OUT=(x='')=>`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*kl
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*kl
endin`;
export const I={
1:`instr 1                              ; one stream of the river. p7 pitch (1 = as drawn), p8 whole length, p9 the table: Hz, spread, ms, spread of ms, delay, streams, FM, p10 which stream
kt     line p4, p3, p4+p3
kx     = limit(kt/p8, 0, 1)*(ftlen(p9)/7-1)
kv     Col p9, 5, kx
aL, aR Stream Col(p9, 0, kx)*p7, Col(p9, 1, kx), Col(p9, 2, kx), Col(p9, 3, kx), Col(p9, 4, kx), kv, Col(p9, 6, kx), p10
kd     = Col(p9, 2, kx)+Col(p9, 3, kx)*.5
kl     = p5*.42/(1+1.5*sqrt(kv*kd/(kd+Col(p9, 4, kx))))*min(1, kt*3+.03)*min(1, (p8-kt)*.8+.01)
${OUT()}`,
2:`instr 2                              ; the river under your hands. p10 which stream
kv     chnget "s5"
aL, aR Stream port(chnget:k("s0"), .03, chnget:i("s0")), chnget:k("s1"), chnget:k("s2"), chnget:k("s3"), chnget:k("s4"), kv, chnget:k("s6"), p10
kd     = chnget:k("s2")+chnget:k("s3")*.5
kl     = .6*chnget:k("sz")*.42/(1+1.5*sqrt(kv*max(.02, kd/max(1, kd+chnget:k("s4")))))*linsegr:k(0, .3, 1, .5, 0)
${OUT()}`,
3:`instr 3                              ; one stream of a stretched sound. p7 half-tones, p8 whole length, p9 the table: where (seconds), half-tones, loudness, scatter, ms, string, -, p10 which stream, p11 the recording
kt     line p4, p3, p4+p3
kx     = limit(kt/p8, 0, 1)*(ftlen(p9)/7-1)
aL, aR Moment Col(p9, 0, kx), Col(p9, 1, kx)+p7, Col(p9, 3, kx), Col(p9, 4, kx), Col(p9, 5, kx), 1, p11, p10
kl     = p5*.62*Col(p9, 2, kx)*min(1, kt*4+.02)*min(1, (p8-kt)*.9+.01)
${OUT()}`,
4:`instr 4                              ; a stretched sound under your hands. p7 half-tones of this key, p8 loudness of this key, p10 which stream, p11 the recording
aL, aR Moment chnget:k("t0"), chnget:k("t1")+p7, chnget:k("t3"), chnget:k("t4"), chnget:k("t5"), 1, p11, p10
kl     = p5*.62*port(chnget:k("t2"), .06, 0)*linsegr:k(0, .15, 1, .9, 0)
${OUT()}`,
5:`instr 5                              ; one source on your walk. p7 where it begins (seconds), p8 whole length, p9 the table: near, left and right, open, p10 the recording
kt     line p4, p3, p4+p3
isec   = ftlen(p10)/ftsr(p10)
kx     = limit(kt/p8, 0, 1)*(ftlen(p9)/7-1)
kn     Col p9, 0, kx
kp     Col p9, 1, kx
ko     Col p9, 2, kx
apos   phasor 1/isec, frac((p7+p4)/isec)
adry   tablei apos, p10, 1
kpos   init p7+p4
kpos   = kpos+1/kr/(1+ko*ko*14)                 ; the nearer you are, the slower its time
${[0,1,2,3,4,5].map(i=>`aL${i}, aR${i} Moment kpos, ${[0,0,-12,0,7,-12][i]}*${[0,0,1,0,1,1][i]}, .03+ko*.1, 90+ko*120, 0, limit(ko*3, 0, 1), p10, ${i}`).join('\n')}
kw     = limit(ko*2, 0, 1)
adry   = adry*cos(kw*1.5708)
awL    = (${[0,1,2,3,4,5].map(i=>'aL'+i).join('+')})*1.5*sin(kw*1.5708)
awR    = (${[0,1,2,3,4,5].map(i=>'aR'+i).join('+')})*1.5*sin(kw*1.5708)
aL     butterlp adry*sqrt(1-kp)+awL*(1-kp*.6), 500+kn*15000   ; what is far away has lost its high tones
aR     butterlp adry*sqrt(kp)+awR*(.4+kp*.6), 500+kn*15000
kl     = p5*kn*min(1, kt*2+.02)*min(1, (p8-kt)*.7+.01)
${OUT()}`,
6:`instr 6                              ; the same, while you walk. p7 which source, p10 the recording
SN     sprintf "wn%d", p7
SP     sprintf "wp%d", p7
SO     sprintf "wo%d", p7
isec   = ftlen(p10)/ftsr(p10)
kn     port chnget:k(SN), .08, 0
kp     port chnget:k(SP), .08, .5
ko     port chnget:k(SO), .15, 0
apos   phasor 1/isec, frac(p7*.37)
adry   tablei apos, p10, 1
kpos   init p7*.37*isec
kpos   = kpos+1/kr/(1+ko*ko*14)
${[0,1,2,3,4,5].map(i=>`aL${i}, aR${i} Moment kpos, ${[0,0,-12,0,7,-12][i]}, .03+ko*.1, 90+ko*120, 0, limit(ko*3, 0, 1), p10, ${i}`).join('\n')}
kw     = limit(ko*2, 0, 1)
adry   = adry*cos(kw*1.5708)
awL    = (${[0,1,2,3,4,5].map(i=>'aL'+i).join('+')})*1.5*sin(kw*1.5708)
awR    = (${[0,1,2,3,4,5].map(i=>'aR'+i).join('+')})*1.5*sin(kw*1.5708)
aL     butterlp adry*sqrt(1-kp)+awL*(1-kp*.6), 500+kn*15000
aR     butterlp adry*sqrt(kp)+awR*(.4+kp*.6), 500+kn*15000
kl     = p5*kn*linsegr:k(0, .5, 1, .9, 0)
${OUT()}`,
7:`instr 7                              ; an event of POD: a small FM tone. p7 Hz, p8 whole length, p9 modulator, p10 index, p11 0 struck, 1 swelling, 2 even
kt     line p4, p3, p4+p3
ku     = kt/p8
kstr   = exp(-5*ku)*min(1, kt*200)
kswe   = sin(3.14159*sqrt(ku))
keve   = min(1, kt*30)
ke     = (p11 == 0 ? kstr : (p11 == 1 ? kswe : keve))*min(1, (1-ku)*12)
asig   foscili ke*p5*.4*(300/max(150, p7))^.2, p7, 1, p9, p10*ke, giSine
kl     = linsegr:k(1, .03, 0)
aL     = asig*.7
aR     = asig*.7
${OUT()}`};
const SRCK=['time','walk'];
export const srcs=l=>[...new Set(l.flatMap(o=>o.k==='time'?[o.src]:o.k==='walk'?o.map.map(q=>q[0]):[]))];
export const prune=(used,l=[])=>TAB+'\n'+srcs(l).map(ft).join('\n')+'\n\n'+[1,3,5,7].filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>TAB+'\n'+Object.keys(FILES).map(ft).join('\n')+'\n\n'+[1,2,3,4,5,6,7].map(i=>I[i]).join('\n\n');
