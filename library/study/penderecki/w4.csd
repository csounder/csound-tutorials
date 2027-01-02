<CsoundSynthesizer>
; With the wood of the bow
; Study Room Krzysztof Penderecki, Dr.B's Csound Instrument Library
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

gkRoom init .4
gkVol  init 1.2
gaL    init 0
gaR    init 0

giTri  ftgen 290, 0, -12, -2, 0,0,0,4,4,4,4,7,7,7,7,12   ; the nearest tone of C major

opcode Body, a, ai                   ; each instrument has another body
ain, iph xin
ab1    butterbp ain, 240+iph*90, 120
ab2    butterbp ain, 760+iph*420, 380
ab3    butterbp ain, 2300+iph*900, 1100
       xout ain*.55+ab1*.8+ab2*.55+ab3*.5
endop

; one string that is bowed. p4: the table with the line, p5: its place in the band (-.5 to .5), p6: how long the line is,
; p7: where we begin in it, p8: loudness, p9: left to right, p10: how it is played, p11: its number, p12: how it grows
instr 1
iph    = frac(p11*.618034+.13)
kt     = limit((timeinsts:k()+p7)/p6, 0, 1)
kc     tablei kt*63.99, p4
kw     tablei kt*63.99+65, p4
kp     = kc+kw*p5
kgr    = (p12 == 1 ? kt^1.6 : (p12 == 2 ? (1-kt)^1.6 : (p12 == 3 ? sin(3.14159*kt) : 1)))
kam    = .55+.45*kgr
if p12 > 0 then
  kam  = .04+.96*kgr
endif
if p10 == 0 then                     ; calm
  kp   = kp+.07*poscil:k(1, 4.6+iph*1.5)
elseif p10 == 1 then                 ; the bow trembles
  kp   = kp+.05*jspline:k(1, 2, 5)
  kam  = kam*(.45+.55*abs(poscil:k(1, 5.2+iph*2.4)))*(1+.25*randh:k(1, 23))
elseif p10 == 2 then                 ; a slow, wide vibrato
  kp   = kp+.5*poscil:k(1, .8+iph*1.7, -1, iph)
elseif p10 == 3 then                 ; the highest tone that there is
  kp   = 91+iph*13+.25*jspline:k(1, .4, 1.6)
  kam  = kam*(.6+.4*jspline:k(1, 3, 9))*1.9
elseif p10 == 8 then                 ; C major
  kn   = int(kp+.5)
  kp   = int(kn/12)*12+table:k(kn%12, 290)+.05*poscil:k(1, 4.8+iph*1.2)
endif
kcps   = cpsmidinn(limit(kp, 24, 112))
as     vco2 .16, portk(kcps, .012, i(kcps))
an     pinker
as     = as+butterbp(an, limit(kcps*2.5, 500, 7000), 1800)*(p10 == 1 ? .09 : .045)
asig   Body as, iph
asig   butterlp asig, limit(kcps*3+900+5200*kam, 600, 12000)
asig   = asig*a(portk(kam, .006, 0))*p8*ampdbfs(-3.5+limit((57-kp)*.12, -6, 2))
iat    = (p7 > .1 ? .06 : (p12 == 0 ? .05+iph*.05 : .2+iph*.5))
irl    = min(.25+iph*.35, p3*.4)
asig   = asig*linseg:a(0, min(iat, p3*.4), 1, max(p3-min(iat, p3*.4)-irl, .01), 1, irl, 0)
kazim  = (p9-.5)*170
kelev  = 0
kwet   = .3
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

; one player with short sounds. Nobody counts with anybody else. p10: how, p13: how often in a second
instr 2
iph    = frac(p11*.618034+.13)
kt     = limit((timeinsts:k()+p7)/p6, 0, 1)
kc     tablei kt*63.99, p4
kw     tablei kt*63.99+65, p4
kgr    = (p12 == 1 ? kt : (p12 == 2 ? 1-kt : (p12 == 3 ? sin(3.14159*kt) : 1)))
krt    = p13*(p12 == 0 ? 1 : .15+1.1*kgr)
knext  init iph*1.1/p13
kr1    random .3, 1.7
kr2    random -.5, .5
kr3    random .45, 1
if timeinsts:k() >= knext then
  event "i", 20+p10-4, 0, (p10 == 6 ? 1.4 : .5), kc+kw*kr2, iph, 0, 0, p8*kr3*(.35+.65*kgr), p9
  knext = timeinsts:k()+kr1/krt
endif
endin

instr 20                             ; behind the bridge
kcps   init 1700+p5*900+p4*9
ae     = expsegr:a(.001, .012, 1, .11+p5*.16, .001, .01, .001)
an     pinker
ax     = an*ae
asig   = mode(ax, kcps, 60)*.055+mode(ax, kcps*1.47, 70)*.05+mode(ax, kcps*2.09, 70)*.035+butterbp(ax, 5200, 3000)*.5
asig   = asig*p8*3.2
kazim  = (p9-.5)*170
kelev  = 0
kwet   = .3
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 21                             ; on the wood
ae     mpulse 1, 0
if1    = 130+p4*2.2+p5*70
an     pinker
asig   = mode(ae, if1, 9)*.9+mode(ae, if1*2.31, 11)*.7+mode(ae, if1*4.1, 9)*.5+butterbp(an, 1500, 1200)*expon:a(.5, .03, .001)*linseg:a(1, .03, 0, 1, 0)
asig   = asig*p8*.8
kazim  = (p9-.5)*170
kelev  = 0
kwet   = .3
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 22                             ; plucked
icp    = cpsmidinn(limit(p4, 28, 104))
as     pluck .6, icp, icp, 0, 1
asig   Body as, p5
asig   = butterlp(asig, 5200)*expseg:a(1, p3*.95, .002, p3*.05, .001)*p8*.95
kazim  = (p9-.5)*170
kelev  = 0
kwet   = .3
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 23                             ; with the wood of the bow
icp    = cpsmidinn(limit(p4, 28, 104))
i1     = .07+.02*p5
ae     = mpulse:a(1, 0)+delay(mpulse:a(.5, 0), i1)+delay(mpulse:a(.26, 0), i1*1.8)
ax     = mode(ae, icp, 55)+mode(ae, icp*2.01, 50)*.6+mode(ae, icp*3.02, 40)*.35
asig   = ax*.5+mode(ae, 1900+800*p5, 9)*.8
asig   = asig*linseg:a(1, p3-.05, 1, .05, 0)*p8*.8
kazim  = (p9-.5)*170
kelev  = 0
kwet   = .3
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall, and out
awL, awR reverbsc gaL, gaR, .88, 7500
a1     = (gaL+awL*gkRoom*.8)*gkVol*1.15
a2     = (gaR+awR*gkRoom*.8)*gkVol*1.15
kpk    max_k abs(a1)+abs(a2), 1, 1
kg     init 1
kto    = (kpk > 1.3 ? 1.3/kpk : 1)
kg     = (kto < kg ? kg+(kto-kg)*.35 : kg+(kto-kg)*.004)
       outs tanh(delay(a1, .005)*a(kg)), tanh(delay(a2, .005)*a(kg))
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
f 300 0 -130 -2 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14 14
i 2 0 8 300 -0.500 8 0 .6 0.08 7 0 3 3
i 2 0 8 300 -0.457 8 0 .6 0.34 7 1 3 3
i 2 0 8 300 -0.413 8 0 .6 0.59 7 2 3 3
i 2 0 8 300 -0.370 8 0 .6 0.85 7 3 3 3
i 2 0 8 300 -0.326 8 0 .6 0.23 7 4 3 3
i 2 0 8 300 -0.283 8 0 .6 0.48 7 5 3 3
i 2 0 8 300 -0.239 8 0 .6 0.74 7 6 3 3
i 2 0 8 300 -0.196 8 0 .6 0.12 7 7 3 3
i 2 0 8 300 -0.152 8 0 .6 0.37 7 8 3 3
i 2 0 8 300 -0.109 8 0 .6 0.63 7 9 3 3
i 2 0 8 300 -0.065 8 0 .6 0.88 7 10 3 3
i 2 0 8 300 -0.022 8 0 .6 0.26 7 11 3 3
i 2 0 8 300 0.022 8 0 .6 0.52 7 12 3 3
i 2 0 8 300 0.065 8 0 .6 0.77 7 13 3 3
i 2 0 8 300 0.109 8 0 .6 0.15 7 14 3 3
i 2 0 8 300 0.152 8 0 .6 0.41 7 15 3 3
i 2 0 8 300 0.196 8 0 .6 0.66 7 16 3 3
i 2 0 8 300 0.239 8 0 .6 0.92 7 17 3 3
i 2 0 8 300 0.283 8 0 .6 0.30 7 18 3 3
i 2 0 8 300 0.326 8 0 .6 0.55 7 19 3 3
i 2 0 8 300 0.370 8 0 .6 0.81 7 20 3 3
i 2 0 8 300 0.413 8 0 .6 0.19 7 21 3 3
i 2 0 8 300 0.457 8 0 .6 0.45 7 22 3 3
i 2 0 8 300 0.500 8 0 .6 0.70 7 23 3 3

i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
