<CsoundSynthesizer>
; The tone itself wanders
; Study Room Giacinto Scelsi, Dr.B's Csound Instrument Library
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

gkTone init 53
giLen  = 11
giCur  ftgen 301, 0, -325, -2, 0   ; five curves: how wide, how it shakes, how bright, how loud, where the tone goes

opcode Color, a, ikkk                ; one tone, and nine who can play it
ik, kcps, kbr, kam xin
an     pinker
if ik == 0 then                      ; horn
  a1   vco2 .5, kcps
  ax   butterlp a1, limit(kcps*(1.2+6*kbr*kam), 120, 9000)
  ax   = ax*.95
elseif ik == 1 then                  ; low flute
  ax   = poscil:a(.5, kcps)+poscil:a(.16+.2*kbr, kcps*2)+poscil:a(.12*kbr, kcps*3)+butterbp(an, kcps*2, kcps*.7+80)*(.28+.3*kbr)
elseif ik == 2 || ik == 7 then       ; cello and viola
  a1   vco2 .42, kcps
  a1   = a1+butterbp(an, limit(kcps*3, 300, 7000), 1500)*.1
  ax   = butterbp(a1, 320+ik*40, 260)*.9+butterbp(a1, 760+ik*60, 500)*.8+butterbp(a1, 2500, 1500)*(.25+1.3*kbr)+a1*.22
elseif ik == 3 then                  ; bass clarinet
  a1   vco2 .5, kcps, 10
  ax   butterlp a1, limit(kcps*(2.5+9*kbr*kam), 200, 9000)
elseif ik == 4 then                  ; a voice, from oo to ah
  a1   buzz .9, kcps, limit(int(6000/(kcps+1)), 2, 60), -1
  ax   = butterbp(a1, 320+420*kbr, 110)*1.5+butterbp(a1, 720+480*kbr, 140)*1.1+butterbp(a1, 2500, 260)*(.25+.7*kbr)+butterlp(an, 900)*.02
elseif ik == 5 then                  ; trombone, and the hand in the mute
  a1   vco2 .5, kcps
  ax   = butterbp(a1, limit(420+2100*kbr, 200, 6000), 420)*1.9+butterlp(a1, kcps*1.5)*.3
elseif ik == 6 then                  ; metal
  ax   = poscil:a(.34, kcps)+poscil:a(.15*kbr+.05, kcps*2.76)+poscil:a(.13*kbr, kcps*5.4)+poscil:a(.3, kcps*1.0031)+butterbp(an, limit(kcps*2.76, 200, 9000), 60)*.5*kbr
else                                 ; the old keyboard: a few tubes, and a filter
  a1   vco2 .3, kcps, 2, .28
  a2   vco2 .2, kcps*.5, 10
  ax   = butterlp(a1+a2, limit(500+5200*kbr, 300, 8000))+butterbp(a1, 1450, 240)*.6
endif
ig[]   fillarray 2.5, 1, 2.4, .95, 9, 4.6, 1, 3, .55   ; so that nobody is louder than the others
       xout ax*ig[ik]
endop

opcode Out, 0, aik                   ; where somebody sits
ain, ip, kpr xin
kazim  = (ip-.5)*170
kelev  = 0
kwet   = .35
aL, aR pan2 ain, ip
gaL    = gaL+aL
gaR    = gaR+aR
endop

; somebody who holds the one tone. p4: color, p5: octaves up or down, p6: seat, p7: where we begin, p8: a place from -1 to 1, p9: number
instr 1
iph    = frac(p9*.618034+.2)
kt     = limit((timeinsts:k()+p7)/giLen, 0, 1)*63.99
kwid   tablei kt, 301
kshk   tablei kt+65, 301
klig   tablei kt+130, 301
klou   tablei kt+195, 301
kgli   tablei kt+260, 301
kbow   = .5+.5*poscil:k(1, 1/(7+iph*6), -1, iph)        ; everybody breathes, and nobody at the same time
kp     = gkTone+12*p5+kwid*p8*.5+(kgli-.5)*2+.035*jspline:k(1, .2, .7)
kp     = kp+kshk^1.5*.42*poscil:k(1, 3.2+iph*1.6+2.4*kshk, -1, iph)
ktr    = 1-limit(kshk-.55, 0, 1)*1.6*(.5+.5*poscil:k(1, 8+iph*3))
kam    = (.05+.95*klou)*(.45+.55*kbow)*ktr
kcps   = cpsmidinn(kp)
asig   Color p4, kcps, limit(klig*(.7+.5*kbow), 0, 1), .35+.65*klou
iat    = (p7 > .1 ? .08 : 1.2+iph*2.5)
asig   = asig*a(portk(kam, .03, 0))*linseg:a(0, min(iat, p3*.3), 1, max(.01, p3-min(iat, p3*.3)-min(2.5, p3*.3)), 1, min(2.5, p3*.3), 0)*.13
       Out asig, p6, 0
endin

; what you have played on the tape. p4: color, p5: octaves, p6: seat, p7: where we begin, p8: its table, p9: how long the gesture is
instr 3
kt     = limit((timeinsts:k()+p7)/p9, 0, 1)*63.99
kben   tablei kt, p8
klou   tablei kt+65, p8
kp     = gkTone+12*p5+kben+klou^2*.3*poscil:k(1, 5.3)
kcps   = cpsmidinn(kp)
asig   Color p4, kcps, .15+.85*klou, klou
asig   = asig*a(portk(klou, .03, 0))*linseg:a(0, .06, 1, max(.01, p3-.36), 1, .3, 0)*.5
       Out asig, p6, 0
endin

instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, .92, 5200
a1     = (gaL+awL*gkRoom*.9)*gkVol*1.3
a2     = (gaR+awR*gkRoom*.9)*gkVol*1.3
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
f 301 0 -325 -2 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.05 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.35 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.6 0.5 0.506 0.512 0.519 0.525 0.531 0.537 0.544 0.55 0.556 0.563 0.569 0.575 0.581 0.588 0.594 0.6 0.606 0.613 0.619 0.625 0.631 0.637 0.644 0.65 0.656 0.662 0.669 0.675 0.681 0.688 0.694 0.7 0.706 0.713 0.719 0.725 0.731 0.738 0.744 0.75 0.756 0.762 0.769 0.775 0.781 0.788 0.794 0.8 0.806 0.813 0.819 0.825 0.831 0.838 0.844 0.85 0.856 0.863 0.869 0.875 0.881 0.887 0.894 0.9
i 1 0 11 0 0 0.15 0 -1.00 0
i 1 0 11 2 0 0.29 0 0.24 1
i 1 0 11 7 1 0.43 0 -0.53 2
i 1 0 11 3 0 0.57 0 0.71 3
i 1 0 11 5 0 0.71 0 -0.06 4
i 1 0 11 1 1 0.85 0 -0.82 5

i 90 0 13
e
</CsScore>
</CsoundSynthesizer>
