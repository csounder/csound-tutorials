<CsoundSynthesizer>
; First the theme. Then the theme: twice as slow
; Study Room Johann Sebastian Bach, The Art of Fugue, Dr.B's Csound Instrument Library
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
instr 1                              ; a plucked string, as in a harpsichord: p4 pitch, p5 place, p6 loudness
asig  = pluck(1, p4, p4, 0, 1)+.5*pluck(1, p4*2, p4*2, 0, 1)
aq    = butterlp(tone(noise(1, 0), 6000), 7000)*expseg:a(1, .012, .001, p3, .001)*.12
asig  = (butterhp(asig, 90)*linsegr:a(0, .001, 1, p3, 1, .07, 0)+aq)*p6
gaL   = gaL+asig*cos(p5*1.57)*.5
gaR   = gaR+asig*sin(p5*1.57)*.5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.16)*1.9), tanh((gaR+awR*0.16)*1.9)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.100 0.403 293.665 0.3 .5
i 1 0.520 0.403 440.000 0.3 .5
i 1 0.940 0.403 349.228 0.3 .5
i 1 1.360 0.403 293.665 0.3 .5
i 1 1.780 0.403 277.183 0.3 .5
i 1 2.200 0.202 293.665 0.3 .5
i 1 2.410 0.202 329.628 0.3 .5
i 1 2.620 0.504 349.228 0.3 .5
i 1 3.145 0.101 391.995 0.3 .5
i 1 3.250 0.101 349.228 0.3 .5
i 1 3.355 0.101 329.628 0.3 .5
i 1 3.460 0.645 293.665 0.3 .5
i 1 4.482 0.806 293.665 0.7 .5
i 1 5.322 0.806 440.000 0.7 .5
i 1 6.162 0.806 349.228 0.7 .5
i 1 7.002 0.806 293.665 0.7 .5
i 1 7.842 0.806 277.183 0.7 .5
i 1 8.682 0.403 293.665 0.7 .5
i 1 9.102 0.403 329.628 0.7 .5
i 1 9.522 1.008 349.228 0.7 .5
i 1 10.572 0.202 391.995 0.7 .5
i 1 10.782 0.202 349.228 0.7 .5
i 1 10.992 0.202 329.628 0.7 .5
i 1 11.202 1.290 293.665 0.7 .5
i 90 0 13.9
e
</CsScore>
</CsoundSynthesizer>
