import{LEAD}from'./lead.js';
export const ORC=LEAD+`
instr 2                                ; the second voice, that comes too late
kenv   linseg 0, .06, 1, max(p3-.18, .01), .7, .12, 0
asig   poscil kenv, p5+poscil:a(p5*.8*kenv, p5*2)
asig   = asig*p4
aL, aR pan2 asig, .74
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.45
endin

instr 3                                ; the chords. p6 is who plays them, p7 where
kv     = 1+.003*poscil:k(1, 4.3+rnd(1))
if p6 == 0 then                         ; an electric piano
 kd    expseg 1, max(p3, .6), .1
 asig  = poscil:a(kd, p5+poscil:a(p5*kd*kd, p5))+poscil:a(.16, p5*7)*expon:a(1, .12, .001)
elseif p6 == 1 then                     ; bows
 a1    vco2 .4, p5*kv
 a2    vco2 .4, p5*1.005/kv
 asig  butterlp a1+a2, 1100+500*linseg:k(0, p3*.5, 1, p3*.5, 0)
 asig  = asig*1.5
elseif p6 == 2 then                     ; strangers, on an open vowel
 a1    vco2 1, p5*kv*(1+rnd(.006)-.003)
 asig  = (reson(a1, 610, 90, 1)+reson(a1, 1050, 110, 1)*.5+reson(a1, 2650, 180, 1)*.22)*.7+butterlp(a1, 300)*.35
elseif p6 == 3 then                     ; brass
 kd    linseg 0, .05, 1, max(p3-.05, .01), .6
 asig  = poscil:a(1, p5+poscil:a(p5*1.9*kd, p5))*.9
elseif p6 == 4 then                     ; little bells of tin
 kd    expon 1, max(p3, .5), .01
 asig  = (poscil:a(1, p5)+poscil:a(.5, p5*2.76)*kd+poscil:a(.25, p5*5.4)*kd*kd)*kd
else                                   ; an organ
 asig  = poscil:a(.6, p5*kv)+poscil:a(.3, p5*2.002)+poscil:a(.2, p5*3)+poscil:a(.1, p5*4.01)
endif
iat    = (p6 == 1 || p6 == 2 ? min(.5, p3*.3) : p6 == 5 ? .06 : .005)
irl    = (p6 == 1 || p6 == 2 ? min(.5, p3*.3) : .08)
asig   = asig*linseg:a(0, iat, 1, max(p3-iat-irl, .001), 1, irl, 0)*p4
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.35
endin

instr 4                                ; the bass
kenv   linseg 0, .015, 1, max(p3-.115, .01), .6, .1, 0
asig   butterlp vco2(1, p5, 12), 300+420*expon:k(1, .3, .05)
asig   = (asig*.7+poscil:a(.6, p5))*kenv*p4
gaL    = gaL+asig*.7
gaR    = gaR+asig*.7
endin

instr 5                                ; the machine
kd     expon 1, p3, .004
an     noise 1, 0
asig   = (p6 == 1 ? butterbp(an, 3100, 900)*1.6 : butterbp(an, p5*6, p5*2)*.9+poscil:a(.9, p5*.5)*kd)*kd*p4
aL, aR pan2 asig, .5+.3*poscil:k(1, .37)
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.12
endin

instr 6                                ; the drums. p6: low, bright, high. p7: a drum set, hands and wood, an old machine
if p6 == 0 then
 if p7 == 1 then
  asig = poscil:a(expon:a(1, .16, .001), expseg:k(190, .05, 105, 1, 100))+butterbp(noise:a(1, 0), 700, 400)*expon:a(1, .02, .001)
 elseif p7 == 2 then
  asig = poscil:a(expon:a(1, .34, .001), expseg:k(120, .04, 52, 1, 46))
 else
  asig = poscil:a(expon:a(1, .2, .001), expseg:k(170, .035, 62, .3, 46, 1, 46))+butterhp(noise:a(.4, 0), 1800)*expon:a(1, .012, .001)
 endif
elseif p6 == 1 then
 if p7 == 1 then
  asig = (poscil:a(1, 620)+poscil:a(.7, 1480))*expon:a(.8, .05, .001)+butterbp(noise:a(1, 0), 1500, 900)*expon:a(1, .06, .001)
 elseif p7 == 2 then
  asig = butterbp(noise:a(1.6, 0), 1250, 1100)*(expon:a(1, .15, .001)+linseg:a(.6, .01, 0, .004, .6, .01, 0, 1, 0))
 else
  asig = poscil:a(expon:a(.6, .11, .001), expseg:k(250, .03, 185, 1, 180))+butterhp(noise:a(1, 0), 1300)*expon:a(.9, .15, .001)
 endif
else
 asig  = (p7 == 1 ? butterbp(noise:a(1.6, 0), 4600, 2200) : butterhp(noise:a(1.1, 0), 7600))*expon:a(1, (p7 == 2 ? .03 : .05), .001)
endif
asig   = asig*p4*linseg:a(1, max(p3-.02, .001), 1, .02, 0)
gaL    = gaL+asig*(p6 == 2 ? .6 : .8)
gaR    = gaR+asig*(p6 == 2 ? .95 : .8)
gaW    = gaW+asig*(p6 == 0 ? .03 : .16)
endin`;
/* only while you listen: the radio, and the tone under your finger. Neither of them is ever saved */
export const LIVE=`
instr 9
asig   table3 line:a(p4*sr, p3, (p4+p3)*sr), 2
if p5 > .5 then
 asig  butterhp asig, 260
 asig  butterlp tanh(asig*2.2)*.62, 4200
endif
asig   = asig*linsegr:a(0, .03, 1, .08, 0)*p6
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 12
kenv   linsegr 0, .015, 1, .09, 0
asig   = (poscil:a(1, p5)+poscil:a(.3, p5*3)+poscil:a(.1, p5*5))*kenv*p4
gaL    = gaL+asig
gaR    = gaR+asig
gaW    = gaW+asig*.2
endin`;
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .023), .89, 7500
       outs tanh((gaL+aw1*gkRoom*1.5)*gkVol*1.5)*.85, tanh((gaR+aw2*gkRoom*1.5)*gkVol*1.5)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
