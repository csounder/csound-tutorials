<CsoundSynthesizer>
; One bar of wood, and a plan of time
; Study Room Bela Bartok, Dr.B's Csound Instrument Library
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
instr 1                              ; a bar of wood, struck
aenv  = expseg:a(1, .09, .12, .25, .001)
a1    = poscil(p4*.55, 1396.9)*aenv+poscil(p4*.22, 1396.9*3.01)*aenv*aenv+poscil(p4*.08, 1396.9*6.1)*aenv*aenv
a2    = tone(noise(p4*.35, 0), 5200)*expseg:a(1, .012, .001, .3, .001)
gaL   = gaL+(a1+a2)*.6
gaR   = gaR+(a1+a2)*.5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.82, 7000
       outs tanh((gaL+awL*0.2)*1.5), tanh((gaR+awR*0.2)*1.5)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.2000 .35 0.55
i 1 0.9273 .35 0.55
i 1 1.6545 .35 0.55
i 1 2.3818 .35 0.60
i 1 2.7455 .35 0.60
i 1 3.1091 .35 0.60
i 1 3.4727 .35 0.60
i 1 3.8364 .35 0.65
i 1 4.0788 .35 0.65
i 1 4.3212 .35 0.65
i 1 4.5636 .35 0.65
i 1 4.8061 .35 0.65
i 1 5.0485 .35 0.65
i 1 5.2909 .35 0.75
i 1 5.4364 .35 0.75
i 1 5.5818 .35 0.75
i 1 5.7273 .35 0.75
i 1 5.8727 .35 0.75
i 1 6.0182 .35 0.75
i 1 6.1636 .35 0.75
i 1 6.3091 .35 0.75
i 1 6.4545 .35 0.75
i 1 6.6000 .35 0.75
i 1 6.7455 .35 0.90
i 1 6.8364 .35 0.90
i 1 6.9273 .35 0.90
i 1 7.0182 .35 0.90
i 1 7.1091 .35 0.90
i 1 7.2000 .35 0.90
i 1 7.2909 .35 0.90
i 1 7.3818 .35 0.90
i 1 7.4727 .35 0.90
i 1 7.5636 .35 0.90
i 1 7.6545 .35 0.90
i 1 7.7455 .35 0.90
i 1 7.8364 .35 0.90
i 1 7.9273 .35 0.90
i 1 8.0182 .35 0.90
i 1 8.1091 .35 0.90
i 1 8.2000 .35 .6
i 90 0 10.5
e
</CsScore>
</CsoundSynthesizer>
