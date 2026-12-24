<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-instrument-patch.csd: A Reverb that Is Connected, Not Mixed
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          connect   "1", "Outl", "reverby", "InL"
          connect   "1", "Outr", "reverby", "InR"

          alwayson  "reverby", 1
          instr     1999  ; the end
          event_i   "e", 0, 5
          endin

          instr     1

aIn       diskin2   "fox.wav", 1
          outleta   "Outl", aIn
          outleta   "Outr", aIn

          endin

          instr     reverby

aInL      inleta    "InL"
aInR      inleta    "InR"

al, ar    reverbsc  aInL, aInR, 0.7, 21000
ifxlev    =         0.5
al        =         (aInL*ifxlev)+(al*(1-ifxlev))
ar        =         (aInR*ifxlev)+(ar*(1-ifxlev))
          outs      al, ar

          endin
</CsInstruments>
<CsScore>
i 1999 0 5  ; stops after 5 seconds
i 1    0 3
</CsScore>
</CsoundSynthesizer>
