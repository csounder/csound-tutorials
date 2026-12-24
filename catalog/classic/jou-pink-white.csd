<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-pink-white.csd: Workbench: White, Pink, White
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
awhite    unirand   2.0

; Normalize to +/-1.0
awhite    =         awhite - 1.0

apink     pinkish   awhite, 1, 0, 0, 1

          outs      (apink * 0dbfs)*p4, (apink * 0dbfs)*p5
          endin
</CsInstruments>
<CsScore>
i 1 0  2 1 0
i 1 5  2 0 1
i 1 10 3 1 1

e
</CsScore>
</CsoundSynthesizer>
