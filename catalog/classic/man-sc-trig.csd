<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-sc-trig.csd: A Click Becomes a Gate
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
km        =         metro(1)
kt        timeinsts
ktrig     =         sc_trig(km, 0.5)
          endin

          instr     2
am        =         upsamp(metro(1))
aenv      =         sc_trig(am, 0.5)
asig      pinker
          outch     1, asig*aenv
          outch     2, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 10
i 2 0 10
</CsScore>
</CsoundSynthesizer>
