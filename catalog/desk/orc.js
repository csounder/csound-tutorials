/* The sounds of the Composer's Desk. Each one gets a pitch in Hz and a brightness from 0 to 1, and gives a tone. Dr.B & Dr.C */
export const SND=[
['Glass','#2f97e0',`opcode Glass, a, kkO                 ; three sines, and the upper two do not belong to the harmonic series
  kcps, kbri, konce xin
  a1     poscil .5, kcps
  a2     poscil .28*kbri, limit(kcps*2.76, 20, 16000)
  a3     poscil .16*kbri*kbri, limit(kcps*5.4, 20, 16000)
         xout a1+a2+a3
endop`],
['Reed','#e07b00',`opcode Reed, a, kkO                  ; a sawtooth behind a filter that opens with the brightness
  kcps, kbri, konce xin
  asaw   vco2 .6, kcps
  asq    vco2 .3, kcps, 10
  afil   moogladder asaw+asq, limit(kcps*(1.5+kbri*kbri*16), 60, 14000), .25
         xout afil*1.3
endop`],
['Strings','#d63b2f',`opcode Strings, a, kkO               ; three players who are never quite together
  kcps, kbri, konce xin
  kv1    jspline .006, 2, 6
  kv2    jspline .007, 2, 6
  kv3    jspline .008, 2, 6
  a1     vco2 .3, kcps*(1+kv1)
  a2     vco2 .3, kcps*(1.004+kv2)
  a3     vco2 .3, kcps*(.996+kv3)
  afil   butterlp a1+a2+a3, limit(kcps*2+600+kbri*7000, 60, 15000)
         xout butterhp(afil, 90)*1.2
endop`],
['Voice','#8a3fd1',`opcode Voice, a, kkO                 ; a throat: from oo over ah to ee
  kcps, kbri, konce xin
  kvib   = 1+.008*sin(2*$M_PI*5.2*timeinsts:k())
  abuz   vco2 1, kcps*kvib
  kf1    = (kbri < .5 ? 320+kbri*2*430 : 750-(kbri-.5)*2*450)
  kf2    = (kbri < .5 ? 700+kbri*2*550 : 1250+(kbri-.5)*2*1050)
  a1     reson abuz, kf1, 80, 1
  a2     reson abuz, kf2, 110, 1
  a3     reson abuz, 2900, 170, 1
         xout (a1+a2*.6+a3*.25)*1.7+butterlp(abuz, 1200)*.12
endop`],
['Metal','#5d6675',`opcode Metal, a, kkO                 ; FM with a ratio that does not fit
  kcps, kbri, konce xin
  kndx   = .4+kbri*7
  a1     foscili .5, kcps, 1, 1.414, kndx, -1
  a2     foscili .25, kcps, 2.76, 1.73, kndx*.4, -1
         xout a1+a2
endop`],
['Breath','#12a08f',`opcode Breath, a, kkO                ; air: noise through a filter that is narrow or wide
  kcps, kbri, konce xin
  anoi   rand 1, 2
  kbw    = 8+kcps*(.02+.7*(1-kbri)*(1-kbri))
  a1     reson anoi, limit(kcps, 30, 15000), kbw, 2
  a2     reson a1, limit(kcps, 30, 15000), kbw*1.5, 2
         xout a2*.07
endop`],
['Wood','#8a5a2b',`opcode Wood, a, kkO                  ; a stick on wood. On a line, it strikes again and again
  kcps, kbri, konce xin
  krate  = (konce > 0 ? .0001 : 5+kbri*22)
  astk   mpulse 60, 1/krate
  a1     reson astk, limit(kcps, 30, 15000), 9+kcps*.012, 1
  a2     reson astk, limit(kcps*2.71, 30, 15000), 25+kcps*.05, 1
  a3     reson astk, limit(kcps*5.1, 30, 15000), 60+kcps*.1, 1
         xout (a1+a2*.5+a3*.3*kbri)*9
endop`],
['Sparks','#c79a00',`opcode Sparks, a, kkO                ; electricity: a tone that jumps between wrong neighbors
  kcps, kbri, konce xin
  krat   randh 3, 9+kbri*50, 2
  a1     foscili .5, kcps, 1, abs(krat)+.5, 1+kbri*9, -1
  kcut   randh .5, 13+kbri*40, 2
         xout a1*(.5+kcut)*1.7
endop`],
['Water','#1f4fd6',`opcode Drop, a, kki                  ; one drop after the other: its pitch goes up while it fades
  kcps, krate, iph xin
  aph    phasor krate, iph
  knew   trigger k(aph), .5, 1
  kdev   init 1
  if knew == 1 then
    kdev   random .7, 1.5
  endif
         xout poscil(1, kcps*kdev*(1+.7*aph))*(1-aph)*(1-aph)*(1-aph)*(1-exp(-60*aph))
endop
opcode Water, a, kkO                 ; three drops at different speeds
  kcps, kbri, konce xin
  krate  = 3+kbri*13
  a1     Drop kcps, krate, 0
  a2     Drop kcps*1.21, krate*.77, .37
  a3     Drop kcps*.83, krate*1.31, .71
         xout (a1+a2*(1-konce)+a3*(1-konce))*1.1
endop`],
['Gravel','#3d3a35',`opcode Gravel, a, kkO                ; many small stones that have a pitch together
  kcps, kbri, konce xin
  adus   dust2 1, 12+kbri*kbri*900
  a1     reson adus, limit(kcps, 30, 15000), 20+kcps*.12, 2
  a2     reson adus, limit(kcps*1.63, 30, 15000), 30+kcps*.2, 2
         xout (a1+a2*.6)*(6-4*kbri)*1.6
endop`]];
const ENV=`iatt   = min(.02, p3*.2)
irel   = min(.08, p3*.3)
aenv   linseg 0, iatt, 1, p3-iatt-irel, 1, irel, 0`;
export const HEAD=(room=.25,vol=.8)=>`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
gkRoom init ${room}                   ; how much of the room
gkVol  init ${vol}                    ; the volume

opcode Shape, a, i                   ; 0 steady, 1 grows, 2 fades, 3 swells, 4 trembles
  ishape xin
  if ishape == 1 then
    ash    expseg .03, p3, 1
  elseif ishape == 2 then
    ash    expseg 1, p3, .03
  elseif ishape == 3 then
    ash    expseg .05, p3*.5, 1, p3*.5, .05
  elseif ishape == 4 then
    ash    = .55+.45*poscil:a(1, 7)
  else
    ash    = 1
  endif
         xout ash
endop

opcode Press, a, i                   ; how hard the pen was pressed. 0: there was no pen
  itab   xin
  apr    init 1
  if itab > 0 then
    apr    = a(tablei:k(linseg:k(0, p3, 1), itab, 1))
  endif
         xout apr
endop

opcode Out, 0, ai                    ; between the two loudspeakers. Instrument 90 collects everything
  asig, ipan xin
  aL, aR pan2 asig, ipan
  gaL    += aL
  gaR    += aR
endop
`;
/* the three kinds of instruments: dot, line, one voice of a mass */
export const INSTR=(i,live='')=>{const n=SND[i][0],pad=n.padEnd(6);return`
;------------------------------------------------------------ ${n.toUpperCase()}
${SND[i][2]}

instr ${11+i}                             ; ${n}, a dot. p4 key, p5 loudness, p6 brightness, p7 place, p8 shape
${live}asig   ${pad} k(cpsmidinn(p4)), k(p6), 1
aenv   linseg 0, min(.005, p3*.2), 1, p3*.45, .45, p3*.55-min(.005, p3*.2)-min(.05, p3*.2), .15, min(.05, p3*.2), 0
       Out asig*aenv*Shape(p8)*p5, p7
endin

instr ${31+i}                             ; ${n}, a line. p4 is the table with its pitches, p9 the one with the pressure of the pen
${live}kkey   tablei linseg:k(0, p3, 1), p4, 1
asig   ${pad} cpsmidinn(kkey), k(p6)
${ENV}
       Out asig*aenv*Shape(p8)*Press(p9)*p5, p7
endin

instr ${51+i}                             ; ${n}, one voice of a mass, between the upper edge p4 and the lower edge p9
${live}kpos   linseg 0, p3, 1
ktop   tablei kpos, p4, 1
klow   tablei kpos, p9, 1
kwan   jspline .06, .1, .5           ; each voice wanders a little in its place
kkey   = klow+(ktop-klow)*limit(p10+kwan, 0, 1)
asig   ${pad} cpsmidinn(kkey), k(p6)
${ENV}
       Out asig*aenv*Shape(p8)*p5, p7
endin`};
export const ROOM=`
;------------------------------------------------------------ THE ROOM
instr 90
aL, aR reverbsc gaL*gkRoom*.6, gaR*gkRoom*.6, .88, 9000
       outs tanh((gaL+aL)*gkVol), tanh((gaR+aR)*gkVol) ; what would be too loud becomes round
gaL    = 0
gaR    = 0
endin
`;

export const CURVES=`
;------------------------------------------------------------ THE DRAWN CURVES of the volume (p4) and the room (p5)
instr 91
kpos   linseg 0, p3, 1
if p4 > 0 then
  gkVol  tablei kpos, p4, 1
endif
if p5 > 0 then
  gkRoom tablei kpos, p5, 1
endif
endin
`;
/* a pen made of recordings: f = [[key, file name], ...] */
export const PEN=(i,name,f,live='')=>{const U='Pen'+(i-9),t=k=>`gi${U}_${k}`,mid=f[f.length>>1],pick=f.length>1?`(ikey < ${(f[0][0]+f[1][0])/2} ? ${t(f[0][0])} : (ikey < ${(f[1][0]+f[2][0])/2} ? ${t(f[1][0])} : ${t(f[2][0])}))`:t(f[0][0]),base=f.length>1?`(ikey < ${(f[0][0]+f[1][0])/2} ? ${f[0][0]} : (ikey < ${(f[1][0]+f[2][0])/2} ? ${f[1][0]} : ${f[2][0]}))`:f[0][0];return`
;------------------------------------------------------------ ${name.toUpperCase()}
${f.map(([k,n],j)=>`${t(k)} ftgen ${2001+(i-10)*10+j}, 0, 0, -1, "${n}", 0, 0, 1`).join('\n')}

instr ${11+i}                             ; ${name}, a dot. p4 key, p5 loudness, p6 brightness, p7 place, p8 shape
${live}ikey   = p4
itab   = ${pick}
ibase  = ${base}                       ; at this key, the recording is as it was
asig   loscil3 1, cpsmidinn(ikey), itab, cpsmidinn(ibase), 0
asig   butterlp asig, limit(1500*16^(p6*1.5), 200, 19000)
aenv   linseg 0, .002, 1, p3-.002-min(.04, p3*.3), 1, min(.04, p3*.3), 0
       Out asig*aenv*Shape(p8)*p5, p7
endin

instr ${31+i}                             ; ${name}, a line: the recording is stretched over it, and its pitch follows the line
${live}kkey   tablei linseg:k(0, p3, 1), p4, 1
ilen   = ftlen(${t(mid[0])})/sr
atim   line ilen*.01, p3, ilen*.92
asig   mincer atim, 1, semitone(kkey-${mid[0]}), ${t(mid[0])}, 1
asig   butterlp asig, limit(1500*16^(p6*1.5), 200, 19000)
${ENV}
       Out asig*aenv*Shape(p8)*Press(p9)*p5, p7
endin

instr ${51+i}                             ; ${name}, one voice of a mass, between the upper edge p4 and the lower edge p9
${live}kpos   linseg 0, p3, 1
ktop   tablei kpos, p4, 1
klow   tablei kpos, p9, 1
kwan   jspline .06, .1, .5
kkey   = klow+(ktop-klow)*limit(p10+kwan, 0, 1)
ilen   = ftlen(${t(mid[0])})/sr
ibeg   = ilen*(.05+.4*p10)
iend   = min(ilen*.95, ibeg+max(.2, ilen*.45))
asig   flooper2 1, semitone(kkey-${mid[0]}), ibeg, iend, (iend-ibeg)*.3, ${t(mid[0])}
asig   butterlp asig, limit(1500*16^(p6*1.5), 200, 19000)
${ENV}
       Out asig*aenv*Shape(p8)*p5, p7
endin`};
