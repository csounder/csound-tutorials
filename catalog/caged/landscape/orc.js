/* Imaginary Csoundscapes: two turntables, a cymbal, a muted piano. Dr.B & Dr.C, January 2027 */
/* name, what is on it, color, how long it is at 78 (seconds) */
export const REC={low:['Tone 433','one tone, 433 Hertz. Nothing else','#d2483c',600],high:['Tone 1000','one tone, 1000 Hertz','#ff8a70',600],glide:['The long slide','from 10,000 Hertz down to 30, in six and a half minutes','#1f5fd6',390],motor:['An engine','it starts badly','#8a5a2b',30],wind:['Wind','around the corner of a house','#2b8a5f',30],heart:['A heartbeat','very near','#b0305a',30],slide:['A landslide','stones, and then bigger ones','#6b6553',12],own:['Your own record','pressed this minute','#7a4fb5',20]};
export const RK=Object.keys(REC),NUMS=[1,2,3,4,6];
export const ORC=`; what is on a record? p: which one, how fast it turns (1 is 78 turns in a minute), and where the needle is, in seconds
opcode Groove, a, ikk
irec, ktu, kt xin
ks      = limit(abs(ktu), 0, 3)
ax      = 0
if irec == 1 then
  ax    poscil .42, 433*ks
elseif irec == 2 then
  ax    poscil .3, 1000*ks
elseif irec == 3 then                  ; 10,000 Hertz at the edge, 30 in the middle
  kf    = 10000*(.003^limit(kt/390, 0, 1))
  ax    poscil .3*limit(1.25-kf/12000, .3, 1)*limit((kf*ks-14)/30, 0, 1), limit(kf*ks, 1, 15000)
elseif irec == 4 then                  ; an engine: explosions, a pipe, and some of them fail
  kn    = 11+16*limit(kt/6, 0, 1)+3*jitter:k(1, .4, 1.3)
  ap    mpulse 1, 1/max(kn*ks, .5)
  kfl   randh .5, kn*ks, 2, 0, .5
  a1    reson ap*a(.5+.5*kfl), limit(92*ks, 20, 9000), 24, 0
  a2    reson ap, limit(210*ks, 20, 9000), 60, 0
  an    = pinker()*follow2(ap, .001, .05)
  ax    = tanh((a1+a2*.7)*.055+an*.8)*.75
elseif irec == 5 then                  ; the wind: noise, and a door that somebody moves slowly
  kw    = .5+.5*rspline(-1, 1, .15*ks+.02, .5*ks+.05)
  an    pinker
  a1    butterbp an, limit((260+900*kw)*ks, 30, 9000), limit((60+130*kw)*ks, 10, 3000)
  a2    butterbp an, limit((700+1900*kw)*ks, 30, 12000), limit(300*ks, 10, 3000)
  ax    = (a1*2.9+a2*.5*kw)*(.35+.9*kw)
elseif irec == 6 then                  ; a heart: two knocks, and a rest
  kp    = frac(kt/.92)*.92
  kq    = (kp < .3 ? kp : kp-.3)
  kg    = (kp < .3 ? 1 : .62)
  ax    poscil kg*min(kq*90, 1)*exp(-kq*17)*(kp < .62 ? 1 : 0), limit((38+44*exp(-kq*34))*ks, 1, 9000)
  ax    = tanh(ax*1.7)*.9+butterbp(pinker(), limit(140*ks, 20, 9000), 60)*min(kq*90, 1)*exp(-kq*40)*kg
elseif irec == 7 then                  ; stones
  kb    = limit(kt/3, 0, 1)*limit((12-kt)/5, 0, 1)
  ad    dust2 .9, 6+380*kb*kb*ks
  a1    reson ad, limit(720*ks, 30, 9000), 260, 0
  a2    reson ad, limit(260*ks, 30, 9000), 110, 0
  ar    butterlp pinker(), limit(150*ks, 20, 9000)
  ax    = tanh((a1*.045+a2*.07)*(.3+kb)+ar*3.4*kb*kb)*.85
elseif irec == 8 then
  ax    table3 a(kt*sr), 401, 0, 0, 0
endif
        xout ax
endop

opcode Deck, 0, aakk                   ; the needle, the dust, the wooden box
ax, aon, ktu, kpan xin
ad      dust .25, 7*abs(ktu)
ah      butterbp pinker(), 2400, 2500
ax      = butterhp(ax+butterhp(ad, 900)*.5+ah*.02, 45)*aon
ax      = butterlp(ax, 7800)
aL, aR  pan2 ax*gkDecks, kpan
gaL     = gaL+aL
gaR     = gaR+aR
endop

instr 1                                ; a record. p4: which one, p5: left to right, p6 and p7: speed at the beginning and at the end, p8: where the needle comes down, p9: loudness, p10: what has passed already, p11: how long it is altogether
ku      = limit((timeinsts:k()+p10)/p11, 0, 1)
kspd    = p6+(p7-p6)*ku
kt      init p8+p10*(p6+(p6+(p7-p6)*p10/p11))/2
kt      = kt+kspd*ksmps/sr
kwow    = 1+.0025*sin(kt*6.2832*1.3)
ax      Groove p4, kspd*kwow, kt
aon     linseg 0, .008, 1, max(.01, p3-.03), 1, .02, 0
        Deck ax*p9, aon, kspd, k(p5)
endin

instr 3                                ; a large Chinese cymbal. p4: 0 = a stroke, 1 = a roll that grows, p5: loudness
p3      = (p4 > 0 ? p3+2.5 : 6)
ain     = pinker()*(p4 > 0 ? linseg:a(0, (p3-2.5)*.85, 1, (p3-2.5)*.15, 0, 3, 0)*(.6+.4*poscil:a(1, 13)) : expon:a(1, .03, .01)*3)
a1      mode ain, 311, 260
a2      mode ain, 487, 330
a3      mode ain, 733, 420
a4      mode ain, 1129, 520
a5      mode ain, 1877, 620
a6      mode ain, 2791, 700
a7      mode ain, 4253, 800
ah      = butterhp(ain, 2500)
asig    = (a1*.5+a2*.7+a3*.8+a4*.8+a5*.7+a6*.6+a7*.5)*(p4 > 0 ? .0009 : .0035)+ah*(p4 > 0 ? .1 : .16)
asig    = tanh(asig*(p4 > 0 ? 20 : 15))*.5*linseg:a(1, p3-.3, 1, .3, 0)*p5*gkCym
aL, aR  pan2 asig, .68
gaL     = gaL+aL
gaR     = gaR+aR
endin

instr 4                                ; the piano. p4: tone (0: a sweep over the lowest strings), p5: loudness
if p4 > 0 then                         ; the palm lies on the strings: wood, and a short tone
  p3    = .9
  icps  = cpsmidinn(p4)
  a1    pluck .7, icps, icps, 0, 1
  a1    = butterlp(a1, 900+1200*p5)*expon:a(1, .16, .05)
  ak    = butterbp(pinker(), 190, 120)*expon:a(1, .02, .01)*2.4
  asig  = (a1*1.5+ak)*linseg:a(0, .001, 1, .8, 1, .09, 0)
else                                   ; the hand goes over the lowest strings, with the pedal down
  p3    = 7
  asig  = 0
  ix    = 0
  an    = pinker()
  aw    = butterbp(an, 130+900*expseg:k(.1, .9, 1, 6, .01), 300)*linseg:a(0, .5, 1, .6, 0, 6, 0)*.5
  a1    wgbow .0, 50, 3, .1, 5, .002
  ap1   = pluck:a(.5, 27.5, 27.5, 0, 1)*linseg:a(0, .002, 1, 6.9, 0)
  ap2   = delay(pluck:a(.5, 30.87, 30.87, 0, 1), .09)
  ap3   = delay(pluck:a(.5, 34.65, 34.65, 0, 1), .19)
  ap4   = delay(pluck:a(.5, 38.89, 38.89, 0, 1), .3)
  ap5   = delay(pluck:a(.5, 46.25, 46.25, 0, 1), .42)
  ap6   = delay(pluck:a(.5, 55, 55, 0, 1), .55)
  asig  = ((ap1+ap2+ap3+ap4+ap5+ap6)*.42+aw)*linseg:a(1, 5.5, 1, 1.5, 0)
endif
asig    = asig*p5*gkPno
aL, aR  pan2 asig, .36
gaL     = gaL+aL
gaR     = gaR+aR
endin
`.replace("  a1    wgbow .0, 50, 3, .1, 5, .002\n","").replace("  asig  = 0\n  ix    = 0\n","");
export const LIVE=`instr 6                                ; you are at the turntable. p4: which one (0, 1), p5: which record, p6: where the needle comes down
Ssp     sprintf "sp%d", p4
kspd    chnget Ssp
kspd    portk kspd, .02, i(kspd)
kt      init p6
kt      = max(kt+kspd*ksmps/sr, 0)
kwow    = 1+.0025*sin(kt*6.2832*1.3)
ax      Groove p5, kspd*kwow, kt
aon     linsegr 0, .008, 1, .02, 0
        Deck ax*.8, aon, kspd, k(.3+.4*p4)
Spo     sprintf "pos%d", p4
        chnset kt, Spo
endin
`;
