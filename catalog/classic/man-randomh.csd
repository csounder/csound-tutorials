<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-randomh.csd: Random Steps between Two Values
; Kevin Conder, Menno Knevel. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Kevin Conder & Menno Knevel, adapted for new args by Francois Pinot.

          seed      0

          instr     1

kmin      init      220  ; Choose a random frequency between 220 and 440 Hz.
kmax      init      440
kcps      init      10   ; Generate new random numbers at 10 Hz.
imode     =         p4
ifstval   =         p5

k1        randomh   kmin, kmax, kcps, imode, ifstval
asig      poscil    1, k1
          outs      asig*.85, asig*.85
          endin
</CsInstruments>
<CsScore>
; each time with a different mode.
i 1 0 1
i 1 2 1 2 330
i 1 4 1 3
e
</CsScore>
</CsoundSynthesizer>
