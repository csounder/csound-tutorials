<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-wgbowedbar.csd: Bowed Bar
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kp        =         p6
asig      wgbowedbar p4, cpspch(p5), 1, kp, 0.995
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
s
i 1 0 .5 .5 7.00 .1  ; short sound
i 1 + .  .3 8.00 .1
i 1 + .  .5 9.00 .1
s
i 1 0 .5 .5 7.00 1  ; longer sound
i 1 + .  .3 8.00 1
i 1 + .  .5 9.00 1

e
</CsScore>
</CsoundSynthesizer>
