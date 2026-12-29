/* The Csound Articulator: the orchestra. Every sign sends one or many of these notes. Dr.B & Dr.C */
export const HEAD=(room,vol)=>`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkVol  init ${vol}
gkRoom init ${room}
gaL    init 0
gaR    init 0
gaV    init 0

opcode Out, 0, ai                    ; to its place, and a little into the room
  asig, iplace xin
  aL, aR pan2 asig, iplace
  gaL    = gaL+aL
  gaR    = gaR+aR
  gaV    = gaV+asig
endop

opcode Edge, a, ii                   ; no clicks at the beginning and at the end
  iup, idown xin
  iu     = min(iup, p3*.4)
  id     = min(idown, p3*.5)
  aenv   linseg 0, iu, 1, p3-iu-id, 1, id, 0
         xout aenv
endop
`;
/* p4 key, p5 a second key, p6 loudness, p7 place, p8 brightness from 0 to 1, p9 a number of its own */
export const INS={
11:['an impulse: two partials that are over at once',`ihz    = cpsmidinn(p4)
idec   = limit(9/ihz, .006, p3)*(1.6-p8)
idec   = min(idec, p3*.9)
aenv   expseg 1, idec, .001, 1, .001
a1     poscil aenv, ihz, -1, .25
a2     poscil aenv*aenv, limit(ihz*2.71, 20, 16000), -1, .25
asig   = a1*.7+a2*p8*.6
       Out asig*p6*.8, p7`],
12:['a band of noise between two keys. p9: how many teeth in a second',`ilo    = cpsmidinn(p4)
ihi    = max(cpsmidinn(p5), ilo*1.06)
ihz    = sqrt(ilo*ihi)
anoi   rand 1, .5+p4*.001, 1
aband  butterbp anoi, ihz, ihi-ilo
aband  butterbp aband, ihz, ihi-ilo
kenv   = 1
if p9 > 0 then
  kph    phasor p9
  kenv   = exp(-5*kph)
endif
asig   = aband*sqrt(ihz/(ihi-ilo))*sqrt(3000/ihz)*1.7*interp(portk(kenv, .002))
       Out tanh(asig)*Edge(.004, .05)*p6*.75, p7`],
13:['a tone that glides from one key to another',`kkey   linseg p4, p3, p5
khz    = cpsmidinn(kkey+.15*jspline(1, 3, 9))
amod   poscil khz*p8*1.6, khz*1.414
asig   poscil .5, khz+amod
       Out asig*Edge(.02, .06)*p6, p7`],
14:['ring modulation: a bell that is not of metal',`ihz    = cpsmidinn(p4)
a1     poscil 1, ihz
a2     poscil 1, ihz*(1.19+p9*.37)
a3     poscil .5, ihz*2.63
asig   = a1*a2+a3*a1*p8
       Out asig*.55*expseg:a(.001, .006, 1, p3-.006, .001)*p6, p7`],
15:['one thread of a cluster: a sine that hardly moves',`ihz    = cpsmidinn(p4)
kdrift jspline ihz*.002, .3, 1.5
a1     poscil .3, ihz+kdrift
a2     vco2 .12*p8, ihz*1.003
       Out (a1+butterlp(a2, min(ihz*6, 15000)))*Edge(.05, .12)*p6, p7`],
16:['a syllable: a buzz behind two resonances that change',`kkey   linseg p4, p3*.4, p5, p3*.6, p5-2
abuz   vco2 .6, cpsmidinn(kkey)
anoi   rand .25, .3
iv1    = 320+520*frac(p9*3.17)
iv2    = 320+520*frac(p9*7.31)
iw1    = 800+1500*frac(p9*5.13)
iw2    = 800+1500*frac(p9*2.77)
kf1    linseg iv1, p3*.6, iv2, p3*.4, iv2
kf2    linseg iw1, p3*.6, iw2, p3*.4, iw2
asrc   = abuz+anoi*p8
a1     reson asrc, kf1, 90, 1
a2     reson asrc, kf2, 130, 1
a3     reson asrc, 2900, 240, 1
asig   = tanh((a1+a2*.8+a3*.35)*2.2)*.55
       Out asig*Edge(.012, .05)*p6, p7`],
17:['a burst that opens: frequency modulation that explodes',`ihz    = cpsmidinn(p4)
kidx   expseg .3, p3, 3+p8*14
kjit   randh ihz*.7, 23+40*p8, .5
amod   poscil ihz*1.31*kidx, ihz*1.31
asig   poscil .5, ihz+amod+kjit*linseg:k(0, p3, 1)
asig   butterlp asig, 13000
       Out asig*linseg:a(0, p3*.75, 1, p3*.25, 0)*p6, p7`],
18:['a tone that trembles between two keys. p9: how often in a second',`kvib   lfo .5, p9
kkey   = p4+(p5-p4)*(.5+kvib)
asig   poscil .5, cpsmidinn(kkey)
a2     poscil .2*p8, cpsmidinn(kkey)*3
       Out (asig+a2)*Edge(.03, .08)*p6, p7`],
19:['a drop: it falls, and it is over',`ihz    = cpsmidinn(p4)
khz    expseg ihz*.55, p3*.12, ihz*1.5, p3*.88, ihz*.8
asig   poscil .7, khz
       Out asig*expseg:a(.001, .004, 1, p3-.004, .001)*p6, p7`],
20:['a rough low buzz: single pulses that one can nearly count',`irate  = p9
kjit   randi irate*.12, 9, .4
aph    phasor irate
asaw   = (1-2*aph)
ihz    = cpsmidinn(p5)
asig   = butterbp(asaw+rand:a(.3, .7)*(1-aph), ihz, ihz*1.2)*1.6+butterlp(asaw, cpsmidinn(p4)*4)*.5
       Out tanh(asig*(.7+p8))*.55*Edge(.01, .04)*p6, p7`]};
export const REC=`instr 21                             ; a recording. p4 key, p5 the last key, p8 brightness, p9 its table
ilen   = ftlen(p9)/sr
kpch   linseg semitone(p4-60), p3, semitone(p5-60)
apos   phasor kpch/ilen
asig   table3 apos*ftlen(p9), p9
asig   butterlp asig, 1500+p8*14000
idur   = min(p3, 8)
       Out asig*Edge(.005, .05)*p6, p7
endin`;
export const INSTR=(n,live='')=>n===21?REC.replace('\nilen','\n'+live+'ilen'):`instr ${n}                             ; ${INS[n][0]}\n${live}${INS[n][1]}\nendin`;
export const ROOM=`instr 90                             ; the room, and the volume
aL, aR reverbsc gaV*.35, delay(gaV, .013)*.35, .84, 7500
aoL    = (gaL+aL*gkRoom*1.6)*gkVol
aoR    = (gaR+aR*gkRoom*1.6)*gkVol
       outs tanh(aoL), tanh(aoR)
gaL    = 0
gaR    = 0
gaV    = 0
endin`;
