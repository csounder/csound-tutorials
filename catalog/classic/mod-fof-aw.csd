<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-fof-aw.csd: One Formant at 840 Hz
; Gadi Sassoon. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1401
a1        fof       .458, 200, 840, 0, 40, .003, .02, .007, 5, 1, 2, p3
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

f 2 0 1024 19 .5 .5 270 .5

i 1401 0 3
</CsScore>
</CsoundSynthesizer>
