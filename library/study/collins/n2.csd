<CsoundSynthesizer>
; large pieces exchanged
; Study Room Collins, Dr.B's Csound Instrument Library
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
awL, awR reverbsc gaL, gaR, 0.6, 7000
       outs tanh((gaL+awL*0.12)*1), tanh((gaR+awR*0.12)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 0 0.12 0 0.182 0.62 1.0000 0.12 1
i 3 0.188 0.12 0 0.208 0.62 1.0000 0.12 1
i 1 0.281 0.36 0 0.347 0.5 60.0000 0.36 1
i 2 0.375 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 0.375 0.12 0 0.156 0.62 1.0000 0.12 1
i 3 0.563 0.12 0 0.208 0.62 1.0000 0.12 1
i 2 0.656 0.3 0 0.115 0.52 200.0000 0.3 1
i 3 0.75 0.12 0 0.182 0.62 1.0000 0.12 1
i 2 0.844 0.3 0 0.108 0.52 200.0000 0.3 1
i 1 0.938 0.36 0 0.471 0.5 60.0000 0.36 1
i 1 1.031 0.36 0 0.298 0.5 60.0000 0.36 1
i 2 1.125 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 1.125 0.12 0 0.156 0.62 1.0000 0.12 1
i 3 1.313 0.4 0 0.179 0.62 5.0000 0.4 1
i 2 1.406 0.3 0 0.101 0.52 200.0000 0.3 1
i 1 1.5 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 1.5 0.12 0 0.182 0.62 1.0000 0.12 1
i 3 1.688 0.12 0 0.208 0.62 1.0000 0.12 1
i 2 1.781 0.3 0 0.122 0.52 200.0000 0.3 1
i 2 1.875 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 1.875 0.12 0 0.156 0.62 1.0000 0.12 1
i 1 2.063 0.36 0 0.372 0.5 60.0000 0.36 1
i 3 2.063 0.12 0 0.182 0.62 1.0000 0.12 1
i 2 2.156 0.3 0 0.108 0.52 200.0000 0.3 1
i 2 2.344 0.3 0 0.137 0.52 200.0000 0.3 1
i 3 2.344 0.12 0 0.156 0.62 1.0000 0.12 1
i 1 2.438 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 2.625 0.12 0 0.182 0.62 1.0000 0.12 1
i 4 2.625 0.12 0 0.195 0.4 780.0000 0.12 1
i 2 2.719 0.291 0 0.342 0.52 200.0000 0.291 1
i 3 2.813 0.198 0 0.179 0.62 5.0000 0.198 1
i 2 2.906 0.104 0 0.126 0.52 200.0000 0.104 1
i 1 3 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 3 0.12 0 0.182 0.62 1.0000 0.12 1
i 3 3.188 0.12 0 0.208 0.62 1.0000 0.12 1
i 2 3.281 0.3 0 0.122 0.52 200.0000 0.3 1
i 2 3.375 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 3.375 0.12 0 0.156 0.62 1.0000 0.12 1
i 1 3.563 0.198 0 0.372 0.5 60.0000 0.198 1
i 3 3.563 0.12 0 0.182 0.62 1.0000 0.12 1
i 2 3.656 0.104 0 0.108 0.52 200.0000 0.104 1
i 2 3.75 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 3.75 0.12 0 0.156 0.62 1.0000 0.12 1
i 3 3.938 0.12 0 0.208 0.62 1.0000 0.12 1
i 2 4.031 0.3 0 0.115 0.52 200.0000 0.3 1
i 3 4.125 0.12 0 0.182 0.62 1.0000 0.12 1
i 2 4.219 0.291 0 0.108 0.52 200.0000 0.291 1
i 1 4.313 0.198 0 0.471 0.5 60.0000 0.198 1
i 1 4.406 0.104 0 0.298 0.5 60.0000 0.104 1
i 2 4.594 0.3 0 0.137 0.52 200.0000 0.3 1
i 3 4.594 0.12 0 0.156 0.62 1.0000 0.12 1
i 1 4.688 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 4.875 0.12 0 0.182 0.62 1.0000 0.12 1
i 4 4.875 0.12 0 0.195 0.4 780.0000 0.12 1
i 2 4.969 0.291 0 0.342 0.52 200.0000 0.291 1
i 3 5.063 0.198 0 0.179 0.62 5.0000 0.198 1
i 2 5.156 0.104 0 0.126 0.52 200.0000 0.104 1
i 2 5.25 0.3 0 0.36 0.52 200.0000 0.3 1
i 3 5.25 0.12 0 0.156 0.62 1.0000 0.12 1
i 3 5.438 0.4 0 0.179 0.62 5.0000 0.4 1
i 2 5.531 0.3 0 0.101 0.52 200.0000 0.3 1
i 1 5.625 0.36 0 0.496 0.5 60.0000 0.36 1
i 3 5.625 0.12 0 0.182 0.62 1.0000 0.12 1
i 3 5.813 0.12 0 0.208 0.62 1.0000 0.12 1
i 2 5.906 0.104 0 0.122 0.52 200.0000 0.104 1
i 90 0 7.5
e
</CsScore>
</CsoundSynthesizer>
