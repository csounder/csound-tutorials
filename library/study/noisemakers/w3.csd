<CsoundSynthesizer>
; A loop of six seconds that crumbles to dust. After an idea of William Basinski
; Study Room The Artists of Noise, Dr.B's Csound Instrument Library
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
gaT1   init 0
gaT2   init 0
instr 1                              ; the melody of the loop, soft and old. p4 loudness, p5 pitch, p6 how dull, p7 place
a1     vco2 .4, p5*(1+poscil:k(.004, .7)), 12
a2     vco2 .3, p5*1.004, 12
asig   butterlp a1+a2, p6
aenv   linseg 0, .5, 1, p3-1.3, .7, .8, 0
asig   = asig*aenv*p4
aL, aR pan2 asig, p7
gaT1   = gaT1+aL
gaT2   = gaT2+aR
endin

instr 50                             ; the tape: the magnetic layer falls off, more and more holes
khole  line 0, p3, .82
krn    randh .5, 9, .37, 1, .5
kopen  port (krn < khole ? .04 : 1), .012
ahiss  rand .006, .71, 1
ahiss  butterhp ahiss, 1800
gaL    = gaL+gaT1*a(kopen)+ahiss
gaR    = gaR+gaT2*a(kopen)+ahiss
gaT1   = 0
gaT2   = 0
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.86, 7000
       outs tanh((gaL+awL*0.4)*1.1), tanh((gaR+awR*0.4)*1.1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 50 0 31
i 1 0.00 2.8 .3 164.81 1100 0.35
i 1 0.00 5.6 .3 82.41 1100 0.41
i 1 1.50 2.6 .3 246.94 1100 0.47
i 1 2.60 3.0 .3 293.66 1100 0.53
i 1 4.10 2.4 .3 220.00 1100 0.59
i 1 6.00 2.8 .3 164.81 930 0.35
i 1 6.00 5.6 .3 82.41 930 0.41
i 1 7.50 2.6 .3 246.94 930 0.47
i 1 8.60 3.0 .3 293.66 930 0.53
i 1 10.10 2.4 .3 220.00 930 0.59
i 1 12.00 2.8 .3 164.81 760 0.35
i 1 12.00 5.6 .3 82.41 760 0.41
i 1 13.50 2.6 .3 246.94 760 0.47
i 1 14.60 3.0 .3 293.66 760 0.53
i 1 16.10 2.4 .3 220.00 760 0.59
i 1 18.00 2.8 .3 164.81 590 0.35
i 1 18.00 5.6 .3 82.41 590 0.41
i 1 19.50 2.6 .3 246.94 590 0.47
i 1 20.60 3.0 .3 293.66 590 0.53
i 1 22.10 2.4 .3 220.00 590 0.59
i 1 24.00 2.8 .3 164.81 420 0.35
i 1 24.00 5.6 .3 82.41 420 0.41
i 1 25.50 2.6 .3 246.94 420 0.47
i 1 26.60 3.0 .3 293.66 420 0.53
i 1 28.10 2.4 .3 220.00 420 0.59
i 90 0 33
e
</CsScore>
</CsoundSynthesizer>
