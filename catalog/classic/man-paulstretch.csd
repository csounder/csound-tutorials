<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-paulstretch.csd: Paulstretch
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giwav     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 1

          instr     1
aout      paulstretch 10, 0.2, giwav
          outs      aout*2.1, aout*2.1
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
