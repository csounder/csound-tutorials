<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-resony.csd: Reson Bank
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                      ; unfiltered noise

kenv      linseg    0, p3*.5, 1, p3*.5, 0  ; envelope
asig      rand      0.7                    ; white noise
          outs      (asig*kenv)*.51, (asig*kenv)*.51

          endin

          instr     2                      ; filtered noise

ksep      =         p4                     ; vary seperation of center frequency of filters in octaves
kenv      linseg    0, p3*.5, 1, p3*.5, 0  ; envelope
asig      rand      0.7
kbf       line      300, p3, 2000          ; vary base frequency
afilt     resony    asig, kbf, 300, 4, ksep
asig      balance   afilt, asig
          outs      (asig*kenv)*.51, (asig*kenv)*.51

          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2 1
i 2 6 2 3

e
</CsScore>
</CsoundSynthesizer>
