<CsoundSynthesizer>
; The door, much faster: birds?
; Study Room Three Who Make Films for the Ear, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
instr 1                              ; a door. p4: speed, p5: loudness, p6: 1 = its tones have been tuned
iv     = p4
kl     line 0, p3, 1
krt    = iv*(26+70*abs(sin(kl*4.1))^2+22*jitter:k(1, 3*iv, 9*iv))
ap     mpulse 1, 1/max(krt, 2)
ap     = ap*6+butterhp(pinker()*.01, 800)
if p6 > 0 then
  a1   reson ap, 220, 3, 1
  a2   reson ap, 277.2, 3, 1
  a3   reson ap, 329.6, 3, 1
  a4   reson ap, 493.9, 4, 1
else
  a1   reson ap, 510*iv, 55*iv, 1
  a2   reson ap, 980*iv*(1+.1*kl), 70*iv, 1
  a3   reson ap, 1720*iv*(1+.06*kl), 120*iv, 1
  a4   reson ap, 3100*iv, 300*iv, 1
endif
asig   = (a1+a2*.8+a3*.6+a4*.35)*linseg:a(0, .03, 1, p3-.25, 1, .2, 0)*p5
aL, aR pan2 asig, .5+.2*poscil:k(1, .2)
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.86, 7000
       outs tanh((gaL+awL*0.35)*1), tanh((gaR+awR*0.35)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.2 0.5 4 .8 0
i 1 0.9 0.3 5 .8 0
i 1 1.9 0.6 3.6 .8 0
i 1 3 0.25 5.6 .8 0
i 1 3.4 0.25 5.2 .8 0
i 1 4.6 0.7 4.2 .8 0
i 1 5.8 0.3 6 .8 0
i 1 6.3 0.5 4.4 .8 0
i 1 7.6 0.4 5 .8 0
i 1 8.3 0.3 3.8 .8 0
i 90 0 10.5
e
</CsScore>
</CsoundSynthesizer>
