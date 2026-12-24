<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-sample-clock.csd: A Clock Starts Notes
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Schedkwhen Generator

kclock    lfo       1, 2, 3
ktrig     trigger   kclock, .5, 0
          schedkwhen ktrig, 0, 0, 2, 0, .1

          endin

          instr     2  ; 32-Bit LFO

kamp      linseg    0, .01, 5000, p3-.01, 0
ifreq     rnd31     440, 0
a1        lfo       kamp, 880+ifreq
          outall    a1/5851

          endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
