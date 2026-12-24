<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-gendy.csd: Gendy: Xenakis' Dynamic Stochastic Synthesis
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

aout      gendy     0.7, 1, 1, 1, 1, 20, 1000, 0.5, 0.5
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
