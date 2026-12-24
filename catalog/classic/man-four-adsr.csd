<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-four-adsr.csd: Four Envelopes Side by Side
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel - 2021

; both amplitude and filter use same ADSR curves
          instr     1
kenv      adsr      .01, .5, .5, p4            ; linear envelope
asig      vco2      kenv, 110                  ; A+D+S+R = p3
asig      rezzy     asig, 500+(kenv*1000), 10  ; same curve but scaled
          outs      asig, asig
          endin

          instr     2                          ; midi behavior
kenv      madsr     .01, .5, .5, p4            ; linear envelope
asig      vco2      kenv, 110                  ; A+D+S = p3, then go into Release stage
asig      rezzy     asig, 500+(kenv*1000), 10  ; same curve but scaled
          outs      asig, asig
          endin

          instr     3
kenv      xadsr     .01, .5, .5, p4            ; exponential envelope
asig      vco2      kenv, 110                  ; A+D+S+R = p3
asig      rezzy     asig, 500+(kenv*1000), 10  ; same curve but scaled
          outs      asig, asig
          endin

          instr     4                          ; midi behavior
kenv      mxadsr    .01, .5, .5, p4            ; exponential envelope
asig      vco2      kenv, 110                  ; A+D+S = p3, then go into Release stage
asig      rezzy     asig, 500+(kenv*1000), 10  ; same curve but scaled
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
s
i 1 1 2 .01  ; same notes for everyone!
i 1 5 . .5
i 1 9 . 1.5
s
i 2 1 2 .01
i 2 5 . .5
i 2 9 . 1.5
s
i 3 1 2 .01
i 3 5 . .5
i 3 9 . 1.5
s
i 4 1 2 .01
i 4 5 . .5
e
</CsScore>
</CsoundSynthesizer>
