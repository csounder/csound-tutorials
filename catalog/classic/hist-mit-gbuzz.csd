<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hist-mit-gbuzz.csd: A Tone from gbuzz
; MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        gbuzz     .854, 200, 2, 1, 1, 1
          display   a1, .005
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 9 1 1 90
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
