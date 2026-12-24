<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-ctrnoise.csd: Noise around a Center
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
anoise    randi     .854, p4
kenv      line      p5, p3, p6
acenter   oscili    anoise, kenv, 1
          outall    acenter
          endin
</CsInstruments>
<CsScore>
; p1 = INSTR #
; p2 = START TIME
; p3 = DURATION TO COMPUTE
; p4 = NOISE FREQUENCY RANGE
; p5 = FREQ SWEEP START
; p6 = FREQ SWEEP END

f 1 0 8192 10 1  ; USE GEN 10 TO PLOT A SINE WAVE WITH 8192 POINTS

i 1 0    4 10   100 2000
i 1 4.5  4 30   100 2000
i 1 9    4 60   100 2000
i 1 13.5 4 100  100 2000
i 1 18   4 150  100 2000
i 1 22.5 4 200  100 2000
i 1 27   4 300  100 2000
i 1 31.5 4 500  100 2000
i 1 36   4 750  100 2000
i 1 40.5 4 1000 100 2000
i 1 45   4 2000 100 2000
e
</CsScore>
</CsoundSynthesizer>
