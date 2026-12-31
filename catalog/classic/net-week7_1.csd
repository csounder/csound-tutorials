<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week7_1.csd: Lesson 7: Noise
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig      rand      .854  ; PRODUCE VALUES BETWEEN -10000 AND 1000
          outall    asig*0.158

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp

i 1 0 2 -
</CsScore>
</CsoundSynthesizer>
