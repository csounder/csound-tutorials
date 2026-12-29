/* Caged Csound: the orchestra of the oracle. Dr.B & Dr.C */
export const HEAD=S=>`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkRoom init ${S.room}
gkVol  init ${S.vol}
gaL    init 0
gaR    init 0
`;
export const INS={1:[`one voice of a hexagram, on its way from the first figure to the second`,`; p4 key, p5 the key at the end, p6 loudness, p7 place, p8 place at the end
; p9 pure (0) or noisy (1), p10 the same at the end, p11 a stroke (0) or a swell (1), p12 the same at the end
kway   linseg 0, p3*.25, 0, p3*.5, 1, p3*.25, 1     ; the change happens in the middle
kkey   = p4+(p5-p4)*kway
knoisy = p9+(p10-p9)*kway
kswell = p11+(p12-p11)*kway
kplace = p7+(p8-p7)*kway
khz    = cpsmidinn(kkey+jspline:k(.12, .3, 2))
asin   poscil 1, khz
ahar   poscil .35, khz*2
ahar2  poscil .16, khz*3
apure  = asin+ahar+ahar2
anoi   rand 1, 2, 1
kbw    = khz*.22
aban   reson anoi, khz, kbw, 2
aodd   poscil 1, khz*1.483
aodd2  poscil 1, khz*2.71
arough = aban*.9+asin*(aodd*.5+aodd2*.35)
amix   = apure*interp(sqrt(1-knoisy))+arough*interp(sqrt(knoisy))
astr   expseg .001, .004, 1, max(p3-.004, .01), .0015
aswe   linseg 0, p3*.45, 1, p3*.55, 0
aenv   = astr*interp(1-kswell)+aswe*interp(kswell)
aend   linseg 1, p3-min(.03, p3*.2), 1, min(.03, p3*.2), 0
asig   = amix*aenv*aend*p6*.33`],
11:['Heaven: strong, high and open',`ihz    = cpsmidinn(p4+12)
a1     vco2 .3, ihz, 12
a2     poscil .5, ihz*1.5
a3     poscil .5, ihz*2.004
a4     poscil .35, ihz*3
asig   = (a1+a2+a3+a4)*.36`],
12:['Earth: it carries',`a1     poscil .8, cpsmidinn(p4-24)
a2     poscil .5, cpsmidinn(p4-24)*1.004
a3     poscil .35, cpsmidinn(p4-12)
anoi   rand .5, 2, 1
asig   = (a1+a2+a3)*.36+butterlp(anoi, 160)*.7`],
13:['Thunder: a stroke, and it rolls away',`anoi   rand 1, 2, 1
kroll  randi .5, 9, 2
kenv   expseg 1, p3, .02
alow   butterlp anoi, 90+500*kenv
alow   butterlp alow, 120+900*kenv
aboom  poscil expseg:k(1, min(p3, 1.6), .001, 1, .001), cpsmidinn(p4-24)*expseg:k(2.2, .12, 1, 1, 1)
asig   = alow*interp(kenv*(.6+kroll))*2.6+aboom*.8`],
14:['Water: drops, one after the other',`kdrop  metro 5+4*randi:k(1, .7, 2), 0
ktrig  delayk kdrop, 0
kkey   trandom kdrop, -5, 9
kenv   init 0
kenv   = (kdrop == 1 ? 1 : kenv*.9988^(ksmps/2))
kbend  init 0
kbend  = (kdrop == 1 ? 0 : kbend+ksmps/sr*4)
adr    poscil portk(kenv, .002), cpsmidinn(p4+12+kkey)*(1+min(kbend, 1.2)*.5)
anoi   rand .4, 2, 1
asig   = adr*.7+butterbp(anoi, 1800, 900)*.12`],
15:['Mountain: a stone, and it stays',`astr   mpulse 1, .9+rnd(.5), .02
anoi   rand 1, 2, 1
abur   = anoi*expseg:a(1, .012, .001, 1, .001)
a1     mode abur+astr, cpsmidinn(p4-12), 90
a2     mode abur+astr, cpsmidinn(p4-12)*2.31, 70
a3     mode abur+astr, cpsmidinn(p4-12)*4.17, 50
asta   poscil .16, cpsmidinn(p4-12)
asig   = tanh((a1+a2*.5+a3*.3)*.05)*1.1+asta*1.6`],
16:['Wind: it whistles, and it never repeats',`anoi   rand 1, 2, 1
kwan   jspline 7, .15, .6
kgust  randi .35, .8, 2
khz    = cpsmidinn(p4+7+kwan)
a1     reson anoi, khz, khz*.05, 2
a1     reson a1, khz, khz*.08, 2
a2     butterbp anoi, 700, 900
asig   = (a1*.035+a2*.25)*interp(.65+kgust)`],
17:['Fire: it crackles, and it shines',`acr    dust2 1, 45
a1     reson acr, 2600+rnd(1500), 900, 0
a2     reson acr, 900, 400, 0
kfl    randi .4, 13, 2
anoi   rand .6, 2, 1
ash    poscil .25*(.6+kfl), cpsmidinn(p4+12)
ash2   poscil .2*(.6-kfl), cpsmidinn(p4+12)*1.498
asig   = (a1*.004+a2*.006)*1.6+butterhp(anoi, 5000)*interp(.12+kfl*.12)+ash+ash2`],
18:['Lake: still, and it glitters',`ktre   lfo .4, 4.6
abe    poscil .35, cpsmidinn(p4)
abe2   poscil .3, cpsmidinn(p4)*1.0035
agl    poscil .16*(.6+ktre), cpsmidinn(p4+24)
agl2   poscil .12*(.6-ktre), cpsmidinn(p4+31)
asig   = abe+abe2+agl+agl2`]};
/* the end of every instrument: its envelope and its place. The page and the room change these lines */
const TAIL=n=>n===1?`aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR`:`kshape linseg (p8 == 2 ? 0 : 1), p3*.2, (p8 == 2 ? 0 : 1), p3*.6, (p8 == 1 ? 0 : 1), p3*.2, (p8 == 1 ? 0 : 1)
aenv   linseg 0, min(${n===13||n===15?'.003':'.4'}, p3*.2), 1, p3*.5, 1, p3*.3, 0
asig   = asig*aenv*interp(kshape)*p6*.6          ; p8: 0 it stays, 1 it goes, 2 it comes
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR`;
export const INSTR=n=>`instr ${n}                             ; ${INS[n][0]}${n>1?'. p4 key, p6 loudness, p7 place':''}\n${INS[n][1]}\n${TAIL(n)}\nendin`;
export const ROOM=`instr 90                             ; the room, and the volume
aL, aR reverbsc gaL*.35, gaR*.35, .9, 8000
aoL    = (gaL+aL*gkRoom*1.6)*gkVol
aoR    = (gaR+aR*gkRoom*1.6)*gkVol
       outs tanh(aoL), tanh(aoR)
gaL    = 0
gaR    = 0
endin`;
export const LIVE=`
instr 2                              ; the knobs of the page
gkRoom portk chnget:k("room"), .03
gkVol  portk chnget:k("vol"), .02
endin

instr 3                              ; stop everything that sounds
${[1,11,12,13,14,15,16,17,18].map(n=>`       turnoff2 ${n}, 0, 0`).join('\n')}
endin
`;
