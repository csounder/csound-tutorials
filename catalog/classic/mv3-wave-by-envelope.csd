<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-wave-by-envelope.csd: An Envelope for the Waveform
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.3b_linseg_oscilikt.csd

          instr     1

kfunc     linseg    1, p3/2, 4, p3/2, 1
iamp      =         .6
kenv      line      1, p3, 0

asuono    oscilikt  iamp*kenv, 220, kfunc

          outall    asuono

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0 1
f 2 0 4096 10 1 1 1 1
f 3 0 4096 10 1 0 .9 0 .8 0 .7
f 4 0 4096 10 1 1 .9 1 .8 1 .7 .6

i 1 0 4
</CsScore>
</CsoundSynthesizer>
