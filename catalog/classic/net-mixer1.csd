<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-mixer1.csd: Mixer and Panner
; Garth Molyneux. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MASTER MIXER AND PANNER
; P3 = DURATION
; P4 = AMPLITUDE FACTOR FOR SIGNAL
; P5 = PANNING FUNCTION FOR SIGNAL
; P6 = ENVLPX ATTACK FOR SIGNAL
; P7 = ENVLPX DECAY FOR SIGNAL
; P8 = SOUNDIN FILE NUMBER
; P9 = SKIPTIME

          instr     1
a1        soundin   "guitar.aif", p9
kenv      envlpx    p4, p6, p3, p7, 5, 1, .01
asig      =         a1*kenv
kramp     oscil1i   0.0, 1, p3, p5
kfacl     =         sqrt (kramp)
kfacr     =         sqrt (1-kramp)
alft      =         asig * kfacl
arght     =         asig * kfacr
          outs      alft, arght
          endin
</CsInstruments>
<CsScore>
; MASTER MIXER AND PANNER SCORE
; P3 = DURATION
; P4 = AMPLITUDE FACTOR FOR SIGNAL
; P5 = PANNING FUNCTION FOR SIGNAL
; P6 = ENVLPX ATTACK FOR SIGNAL
; P7 = ENVLPX DECAY FOR SIGNAL
; P8 = SOUNDIN FILE NUMBER
; P9 = SKIPTIME
; FUNCTIONS
; ALL LEFT
f 1 0.0 512 7 1 512 1
; ALL RIGHT
f 2 0.0 512 7 0 512 0
; MIDDLE
f 3 0.0 512 7 .5 512 .5
; LEFT TO RIGHT
f 4 0.0 513 7 1 512 0 1 0
; RIGHT TO LEFT
f 5 0.0 513 7 0 512 1 1 1
; LEFT TO RIGHT TO LEFT
f 6 0.0 513 7 1 256 0 256 1 1 1
; RIGHT TO LEFT TO RIGHT
f 7 0.0 513 7 0 256 1 256 0 1 0
; ALL OVER THE PLACE
f 8 0.0 513 7 .5 63 .95 50 0 50 .3 50 .85 50 .80 50 .03 50 1 50 .12 50 .10 50 .5
; ALSO ALL OVER THE PLACE
f 9 0.0 513 7 .5 63 .95 50 .02 50 .3 50 .85 50 .80 50 .06 50 .98 50 .03 50 .10 50 .5
; ALL LEFT THEN ALL RIGHT
f 10 0.0 513 7 1 256 1 1 0 256 0
; INSTRUMENT CARDS
i 1 0.00 3.00 0.50 4 0.010 0.010 5 0.0000
i 1 2.00 3.00 0.70 5 0.010 0.010 5 0.1000
i 1 5.00 3.00 0.30 8 0.010 0.010 5 0.3000
e
</CsScore>
</CsoundSynthesizer>
