<CsoundSynthesizer>
; with the overtones 7, 9 and 11
; Study Room Magnusson, Dr.B's Csound Instrument Library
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
giSine ftgen 0, 0, 16384, 10, 1
giKey  ftgen 0, 0, 16384, 10, 1, .35, .12, .2, .05, .08, .02, .04

instr 1                              ; a big drum. p9 is the speed: 2 is an octave higher
kt     line p4, p3, p4+p3
kf     = (48+170*exp(-kt*48*p9))*p9
a1     oscili exp(-kt*9*p9)*min(1, kt*900+.2)*min(1, max(0, (p8-kt)*90)), kf, giSine
a1     = tanh(a1*1.7)*.8
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 2                              ; a snare drum
kt     line p4, p3, p4+p3
kg     = min(1, max(0, (p8-kt)*90))
an     rand .6, 2
an     butterhp an, min(9000, 1400*p9)
an     butterlp an, min(15000, 9500*p9)
a2     oscili .42*exp(-kt*26), 188*p9, giSine
a3     oscili .2*exp(-kt*34), 331*p9, giSine
a1     = (an*exp(-kt*17)+a2+a3)*interp(kg)
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 3                              ; a hi-hat. p7 is how long it rings: 1 closed, 6 open
kt     line p4, p3, p4+p3
kg     = min(1, max(0, (p8-kt)*120))
an     rand .5, 2
a2     vco2 .16, 411*p9, 10
a3     vco2 .16, 557*p9, 10
a4     vco2 .16, 823*p9, 10
a1     butterhp an*.7+a2+a3+a4, min(12000, 7200*p9)
a1     = a1*exp(-kt*62/p7)*interp(kg)*.9
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 4                              ; a rim, or a tom, or a small block of wood, by the pitch p7
kt     line p4, p3, p4+p3
kg     = min(1, max(0, (p8-kt)*90))
kf     = p7*p9*(1+.35*exp(-kt*50))
a1     oscili .7*exp(-kt*(6+p7*.03)), kf, giSine
a2     oscili .25*exp(-kt*(16+p7*.05)), kf*2.42, giSine
a1     = (a1+a2)*interp(kg)*min(1, kt*2000+.1)
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 5                              ; a plucked tone
kt     line p4, p3, p4+p3
ke     = min(1, kt*400)*min(1, max(0, (p8-kt)*12))
a1     vco2 .5, p7, 0
a2     vco2 .35, p7*1.004, 10
a1     butterlp a1+a2, min(12000, p7*1.2+(500+4200*p9)*exp(-kt*9))
a1     = a1*interp(ke)*exp(-kt*2.6)
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 6                              ; a bass
kt     line p4, p3, p4+p3
ke     = min(1, kt*250)*min(1, max(0, (p8-kt)*20))
a1     vco2 .6, p7, 0
a2     oscili .5, p7, giSine
a1     butterlp a1, min(8000, 160+p7*2+900*p9*exp(-kt*7))
a1     = tanh((a1+a2)*1.2)*interp(ke)*.75
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 7                              ; a soft key
kt     line p4, p3, p4+p3
ke     = min(1, kt*90)*min(1, max(0, (p8-kt)*5))*(.35+.65*exp(-kt*1.8))
km     = 1.6*exp(-kt*3)*p9
a2     oscili km*p7, p7*2, giSine
a1     oscili .5, p7+a2, giKey
a1     = a1*interp(ke)
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 8                              ; one tone of the ring, as it walks past a loudspeaker
kt     line p4, p3, p4+p3
ku     = min(1, kt/p8)
ke     = sin(3.14159*ku)
ke     = ke*ke
kd     randi .0012, .7, rnd(1)
a1     vco2 .4, p7*(1+kd), 0
a2     vco2 .4, p7*(1-kd)*1.0006, 0
a1     butterlp a1+a2, min(9000, p7*1.5+p7*5*ke*p9+80)
a1     = a1*interp(ke)
gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.22)*1), tanh((gaR+awR*0.22)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 8 0 2.062 0 0.252 0.28 55.0000 2.062 0.6
i 8 0 1.05 0 0.095 0.05 385.0000 1.05 0.6
i 8 0 1.269 0 0.084 0.05 495.0000 1.269 0.6
i 8 0 1.167 0 0.076 0.95 605.0000 1.167 0.6
i 8 0.15 2.4 0 0.095 0.95 385.0000 2.4 0.6
i 8 0.187 3.75 0 0.252 0.72 55.0000 3.75 0.6
i 8 0.5 2.333 0 0.076 0.72 605.0000 2.333 0.6
i 8 0.808 1.615 0 0.084 0.28 495.0000 1.615 0.6
i 8 1.65 2.4 0 0.095 0.72 385.0000 2.4 0.6
i 8 1.962 1.615 0 0.084 0.72 495.0000 1.615 0.6
i 8 2.062 3.75 0 0.252 0.95 55.0000 3.75 0.6
i 8 2.167 2.333 0 0.076 0.28 605.0000 2.333 0.6
i 8 3.115 1.615 0 0.084 0.95 495.0000 1.615 0.6
i 8 3.15 2.4 0 0.095 0.28 385.0000 2.4 0.6
i 8 3.833 2.333 0 0.076 0.05 605.0000 2.333 0.6
i 8 3.937 3.75 0 0.252 0.05 55.0000 3.75 0.6
i 8 4.269 1.615 0 0.084 0.05 495.0000 1.615 0.6
i 8 4.65 2.4 0 0.095 0.05 385.0000 2.4 0.6
i 8 5.423 1.615 0 0.084 0.28 495.0000 1.615 0.6
i 8 5.5 2.333 0 0.076 0.95 605.0000 2.333 0.6
i 8 5.812 3.75 0 0.252 0.28 55.0000 3.75 0.6
i 8 6.15 2.4 0 0.095 0.95 385.0000 2.4 0.6
i 8 6.577 1.615 0 0.084 0.72 495.0000 1.615 0.6
i 8 7.167 2.333 0 0.076 0.72 605.0000 2.333 0.6
i 8 7.65 2.4 0 0.095 0.72 385.0000 2.4 0.6
i 8 7.687 3.75 0 0.252 0.72 55.0000 3.75 0.6
i 8 7.731 1.615 0 0.084 0.95 495.0000 1.615 0.6
i 8 8.833 2.333 0 0.076 0.28 605.0000 2.333 0.6
i 8 8.885 1.615 0 0.084 0.05 495.0000 1.615 0.6
i 8 9.15 2.4 0 0.095 0.28 385.0000 2.4 0.6
i 8 9.563 3.438 0 0.252 0.95 55.0000 3.438 0.6
i 8 10.038 1.615 0 0.084 0.28 495.0000 1.615 0.6
i 8 10.5 2.333 0 0.076 0.05 605.0000 2.333 0.6
i 8 10.65 2.35 0 0.095 0.05 385.0000 2.35 0.6
i 8 11.192 1.615 0 0.084 0.72 495.0000 1.615 0.6
i 8 11.438 1.563 0 0.252 0.05 55.0000 1.563 0.6
i 8 12.15 0.85 0 0.095 0.95 385.0000 0.85 0.6
i 8 12.167 0.833 0 0.076 0.95 605.0000 0.833 0.6
i 8 12.346 0.654 0 0.084 0.95 495.0000 0.654 0.6
i 90 0 14
e
</CsScore>
</CsoundSynthesizer>
