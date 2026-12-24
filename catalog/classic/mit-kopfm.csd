<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-kopfm.csd: FM with Ratios from the Score
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimaxamp  =         .977

          instr     1
; AN EXPERIMENT WITH FM SYNTHESIS

; p3            =         duration
; p4            =         carrier amplitude (1 = full-volume)
; p5            =         carrier frequency (cps)
; p6            =         ratio of modulating pitch to carrier
; p7            =         ratio of maximum modulation index to modulating frequency

imfreq    =         p6 * p5                          ; MODULATING FREQUENCY
immax     =         p7 * imfreq                      ; MAX MODULATION OF CARRIER FREQ. (IN CPS)

kmenv     linseg    1, p3/6, 0, p3 - (p3/6), 0       ; MODULATION ENVELOPE
koenv     expseg    0.8, p3/6, 1, p3 - (p3/6), 0.01  ; OUTPUT ENVELOPE

amod      oscil     kmenv * immax, imfreq, 1
aout      oscil     koenv * p4, p5 + amod, 1

          outall    aout * gimaxamp
          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR FM EXPERIMENTS

; SINE TABLE
f 1 0 8192 10 1

; Instr    Time Dur  CarAmp    CarPch    ModRat    MaxMod
; CLANG!!!
i 1 0 5 1 200 1.4 10

; PIANOLIKE
i 1 5 3 1 200 3 2
i 1 8 2 1 500 3 2

; DRUMS
i 1 10    .25 1 80  .6 25
i 1 10.5  .25 1 100 .6 25
i 1 10.75 .25 1 80  .6 25

i 1 11   .5 1 200  .6 25
i 1 11.5 1  1 1000 .6 5
e
</CsScore>
</CsoundSynthesizer>
