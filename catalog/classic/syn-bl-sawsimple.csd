<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bl-sawsimple.csd: Sawtooth from a Smooth Step, Shorter
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         p4
imainlobezero =         22050
aramp     phasor    icps
ascaledramp =         2*aramp-1
aindex    =         .5*imainlobezero/4.5/icps*ascaledramp
aread     tablei    aindex, 1, 1, .5
aout      =         aread-ascaledramp
adeclick  linseg    0, 1/icps, 1, p3-2/icps, 1, 1/icps, 0
          outall    (adeclick*aout)*.88
          endin
</CsInstruments>
<CsScore>
f 1 0 65537 -9 .5 -1.1962890625 90 1.5 .2392578125 90 2.5 -.0478515625 90 3.5 .0048828125 90
i 1 0 1 220
i 1 1 1 440
i 1 2 1 880
i 1 3 1 1760
e
</CsScore>
</CsoundSynthesizer>
