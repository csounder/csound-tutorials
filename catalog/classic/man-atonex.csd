<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-atonex.csd: Atone in Layers
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1    ; unfiltered noise

asig      rand      0.7  ; white noise
          outs      asig*.79, asig*.79

          endin

          instr     2    ; filtered noise

asig      rand      0.7
khp       line      100, p3, 3000
afilt     atonex    asig, khp, 32

; Clip the filtered signal's amplitude to 85 dB.
a1        clip      afilt, 2, ampdb(85)
          outs      a1*.79, a1*.79
          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2

e
</CsScore>
</CsoundSynthesizer>
