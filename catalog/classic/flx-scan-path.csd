<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-scan-path.csd: Scanned Synthesis: a Path through the String
; Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
andx      phasor    440
a1        table     andx*8192, 1
          outs      (a1*.2)*4.2, (a1*.2)*4.2
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 1 0 4
</CsScore>
</CsoundSynthesizer>
