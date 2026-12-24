<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04h06-scan-trajectories2.csd: A Sine Read in Another Order
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
andx      phasor    440
andx      table     andx*8192, 1  ; read the table out of order!
a1        table     andx*8192, 1
          outs      (a1*.2)*4.3, (a1*.2)*4.3
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 -5 .001 8192 1
i 1 0 4
</CsScore>
</CsoundSynthesizer>
