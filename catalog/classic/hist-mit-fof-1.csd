<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hist-mit-fof-1.csd: FOF, a First Sound
; MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a2        line      400, p3, 800
a1        fof       .671, 5, a2, 1, 1, .003, .503, .1, 3, 1, 1, p3, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 1 0 10
</CsScore>
</CsoundSynthesizer>
