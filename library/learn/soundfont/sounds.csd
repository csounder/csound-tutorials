<CsoundSynthesizer>
<CsOptions>
-d
</CsOptions>
<CsInstruments>
; The sounds of "DrB small font", by Dr.B & Dr.C. Every note of the score becomes one sample.
sr     = 44100
ksmps  = 1
nchnls = 1
0dbfs  = 1

instr 1                              ; GLASS KEYS: key, brightness
icps   = cpsmidinn(p4)
idx    = p5*(1.6-.4*(p4-45)/36)
a1     = foscili(.5, icps, 1, 1, idx*expon:k(1, 1.2, .12)+.15, -1)
a2     = foscili(.22*p5, icps, 1, 14, 1.2*expon:k(1, .25, .01), -1)
       out (a1+a2)*linseg:a(0, .002, 1)*expon:a(1, 3, .25)
endin

instr 2                              ; VOICE, an ah: key, brightness
icps   = cpsmidinn(p4)
kvib   = 1+.006*linseg:k(0, .35, 0, .3, 1)*sin(6.283185307179586*5*timeinsts())
abuz   buzz 1, icps*kvib, int(12000/icps), -1
abuz   tone abuz, 500+1500*p5
a1     reson abuz, 700, 90, 1
a2     reson abuz, 1150, 110, 1
a3     reson abuz, 2700, 170, 1
a4     reson abuz, 3400, 220, 1
       out (a1+a2*.6+a3*.35*p5+a4*.2*p5+abuz*.02)*linseg:a(0, .06, 1)*.5
endin

instr 4                              ; BASS
icps   = cpsmidinn(p4)
asig   = vco2(.5, icps)+vco2(.3, icps*1.003, 12)
asig   moogladder asig, 200+3000*expon:k(1, .35, .03), .35
       out asig*linseg:a(0, .002, 1)*expon:a(1, 2, .3)
endin

instr 5                              ; the drums
if p4 == 36 then
  asig   = poscil(.95, 47+190*expon:k(1, .035, .1))*expon:a(1, .35, .01)
elseif p4 == 38 then
  asig   = (butterhp:a(noise(.6, 0), 1200)+poscil(.5, 185+60*expon:k(1, .02, .1)))*expon:a(1, .2, .01)
elseif p4 == 39 then
  asig   = butterbp:a(noise(2.2, 0), 1300, 700)*(expon:a(1, .16, .01)*(.6+.4*cos(6.283185307179586*85*timeinsts())))
elseif p4 == 42 then
  asig   = butterhp:a(noise(.6, 0), 7500)*expon:a(1, .06, .01)
elseif p4 == 46 then
  asig   = butterhp:a(noise(.55, 0), 7000)*expon:a(1, .5, .01)
elseif p4 == 45 || p4 == 48 then
  asig   = poscil(.8, (p4 == 45 ? 95 : 150)*(1+.8*expon:k(1, .05, .1)))*expon:a(1, .35, .01)
elseif p4 == 49 then
  asig   = (butterhp:a(noise(.5, 0), 4000)+.12*poscil(1, 3127)*poscil(1, 4711))*expon:a(1, 1.1, .01)
else
  asig   = (vco2(.3, 562, 10)+vco2(.3, 845, 10))*expon:a(1, .25, .01)
endif
       out asig*linseg:a(0, .001, 1)
endin

instr 6                              ; the ship
kt     timeinsts
if p4 == 48 then                     ; engine, for a loop
  asig   = moogladder(vco2(.4, 41)+vco2(.4, 41.5)+noise(.2, 0), 260+90*sin(6.283185307179586*kt), .3)
elseif p4 == 50 then                 ; laser
  asig   = vco2(.6, 180+2600*expon:k(1, .12, .1), 10)*expon:a(1, .3, .01)
elseif p4 == 52 then                 ; door
  asig   = butterbp:a(noise(3, 0), expseg:k(400, .35, 3800, .35, 500), 500)*linseg:a(0, .05, 1, .5, 1, .1, 0)
elseif p4 == 53 then                 ; alarm, for a loop
  asig   = vco2(.4, (frac(kt*2) < .5 ? 660 : 880), 12)
elseif p4 == 55 then                 ; beam
  asig   = (poscil(.25, 1200+30*sin(6.283185307179586*13*kt))+poscil(.25, 1510+40*sin(6.283185307179586*9*kt))+poscil(.2, 2012+50*sin(6.283185307179586*17*kt)))*linseg:a(0, .3, 1, .9, 1, .3, 0)
elseif p4 == 57 then                 ; warp
  asig   = moogladder(vco2(.5, expseg:k(40, 1.1, 700, .15, 30))+noise(.15, 0), expseg:k(200, 1.1, 9000, .15, 100), .3)*linseg:a(0, .2, 1, .9, 1, .15, 0)
elseif p4 == 59 then                 ; the computer thinks
  asig   = poscil(.4, 500+1700*randh:k(.5, 14)+900)*linseg:a(0, .01, 1, .75, 1, .04, 0)
else                                 ; hello
  asig   = poscil(.4, (kt < .13 ? 1318.5 : 1975.5))*linseg:a(0, .005, 1, .3, 1, .1, 0)
endif
       out asig*linseg:a(0, .001, 1)
endin
</CsInstruments>
<CsScore>
SCORE
</CsScore>
</CsoundSynthesizer>
