<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-gen41.csd: A Loaded Die
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

k1        duserrnd  1
asig      poscil    .5, 220*k1, 2
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
f 1 0 -20 -41 2 .1 8 .9  ; choose 2 at 10% probability, 8 at 90%

f 2 0 8192 10 1

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
