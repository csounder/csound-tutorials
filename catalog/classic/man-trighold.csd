<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-trighold.csd: Hold a Trigger
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
km        =         metro(1)
kt        timeinsts
ktrig     =         trighold(km, 0.5)
; printks "t=%f  km=%f    ktrig=%f\n", 0.01, kt, km, ktrig
          endin

          instr     2
am        =         upsamp(metro(1))
aenv      =         trighold(am, 0.5)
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
