<CsoundSynthesizer>
; from the third turn on, backwards
; Study Room McLean, Dr.B's Csound Instrument Library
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
i 1 0 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 0 0.275 0 0.211 0.4 293.6648 0.275 0.55
i 5 0.25 0.275 0 0.211 0.46 349.2282 0.275 0.55
i 5 0.5 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 0.75 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 0.75 0.275 0 0.211 0.52 440.0000 0.275 0.55
i 2 1 0.35 0 0.341 0.52 200.0000 0.35 1
i 5 1 0.275 0 0.211 0.4 587.3295 0.275 0.55
i 1 1.5 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 1.5 0.275 0 0.211 0.55 493.8833 0.275 0.55
i 5 1.75 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 2 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 2 0.275 0 0.211 0.4 293.6648 0.275 0.55
i 5 2.25 0.275 0 0.211 0.46 349.2282 0.275 0.55
i 5 2.5 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 2.75 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 2.75 0.275 0 0.211 0.52 440.0000 0.275 0.55
i 2 3 0.35 0 0.341 0.52 200.0000 0.35 1
i 5 3 0.275 0 0.211 0.4 587.3295 0.275 0.55
i 1 3.5 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 3.5 0.275 0 0.211 0.55 493.8833 0.275 0.55
i 5 3.75 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 2 4 0.35 0 0.341 0.52 200.0000 0.35 1
i 5 4 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 4.25 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 4.25 0.275 0 0.211 0.55 493.8833 0.275 0.55
i 5 4.75 0.275 0 0.211 0.4 587.3295 0.275 0.55
i 1 5 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 5 0.275 0 0.211 0.52 440.0000 0.275 0.55
i 5 5.25 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 5 5.5 0.275 0 0.211 0.46 349.2282 0.275 0.55
i 1 5.75 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 5.75 0.275 0 0.211 0.4 293.6648 0.275 0.55
i 2 6 0.35 0 0.341 0.52 200.0000 0.35 1
i 5 6 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 6.25 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 6.25 0.275 0 0.211 0.55 493.8833 0.275 0.55
i 5 6.75 0.275 0 0.211 0.4 587.3295 0.275 0.55
i 1 7 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 7 0.275 0 0.211 0.52 440.0000 0.275 0.55
i 5 7.25 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 5 7.5 0.275 0 0.211 0.46 349.2282 0.275 0.55
i 1 7.75 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 7.75 0.275 0 0.211 0.4 293.6648 0.275 0.55
i 2 8 0.35 0 0.341 0.52 200.0000 0.35 1
i 5 8 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 1 8.25 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 8.25 0.275 0 0.211 0.55 493.8833 0.275 0.55
i 5 8.75 0.275 0 0.211 0.4 587.3295 0.275 0.55
i 1 9 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 9 0.275 0 0.211 0.52 440.0000 0.275 0.55
i 5 9.25 0.275 0 0.211 0.49 391.9954 0.275 0.55
i 5 9.5 0.275 0 0.211 0.46 349.2282 0.275 0.55
i 1 9.75 0.4 0 0.496 0.5 60.0000 0.4 1
i 5 9.75 0.275 0 0.211 0.4 293.6648 0.275 0.55
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
