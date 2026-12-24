<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-t.csd: The Hopping Balrog
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gie0      =         0.00001

          instr     1
; THE HOPPING BALROG

; p3            =         duration (should be at least 20s)
; p4            =         amplitude
; p5            =         frequency (cps) (low tones good)

imodcyc   =         8                   ; NUMBER OF CYCLES THE MODULATION MAKES IN TOTAL DURATION
ispaccyc  =         4                   ; NUMBER OF CYCLES THE SPATIAL LOCATION MAKES
imaxhite  =         10000000000         ; MAXIMUM HEIGHT REACHED BY BALROG (1 X 10^10)

kf        oscil     .15, imodcyc/p3, 1  ; MODULATION FREQUENCY SWEEP
kmfreq    =         ((kf - .85) * p5) + p5

kmod      linseg    0, p3, 200          ; INDEX OF MODULATION
kindx     =         kmod * kmfreq

khite     expseg    1, p3, imaxhite     ; HEIGHT ENVELOPE

kpan      oscil     .5, ispaccyc/p3, 2  ; PAN SWEEPER (COSINE)
klamt     =         kpan + .5

amod      oscil     kindx, kmfreq, 1    ; THE FM
afm       oscil     p4, p5 + amod, 1

arevb     reverb    afm, 1
arev      =         arevb / 11

kdryamt   =         1 / khite
krevamt   =         1/ sqrt(khite)

asig      =         (afm * kdryamt) + (arev * krevamt)

; PANNING
alsig     =         asig * klamt
arsig     =         asig * (1 - klamt)
          outs      alsig, arsig
          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR FM EXPERIMENTS

; SINE TABLE
f 1 0 8192 10 1
f 2 0 8192 11 1

; Instr Time Dur CarAmp CarPch
i 1     0    10  .763   100
; i1  0    40   25000     100
; i1  5    35   25000     200
; i1  10   30   25000     300
e
</CsScore>
</CsoundSynthesizer>
