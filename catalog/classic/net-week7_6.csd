<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week7_6.csd: Lesson 7: Noise That Glides
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

kenv      linseg    0, p3*.5, 1, p3*.5, 0  ; UP-DOWN RAMP ENVELOPE
kran      randh     50, kr                 ; PRODUCE VALUES BETWEEN -50 AND 50
kcent     line      1000, p3, 200          ; RAMPCENTRE FREQENCY 1000 TO 200
kran      =         kran+kcent             ; SHIFT RAND VALUES TO BASE FREQUENCY
asig      oscil     kenv*p4, kran, 1       ; GENERATE A BAND OF NOISE
          outall    asig

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp

i 1 0 2 .854
</CsScore>
</CsoundSynthesizer>
