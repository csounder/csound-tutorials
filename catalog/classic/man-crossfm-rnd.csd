<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-crossfm-rnd.csd: Cross FM with Random Indexes
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; Generate a random number from 0 to 5
irand1    =         rnd(5)
; Generate a random number from 0 to 13
irand2    =         rnd(13)

a1, a2    crossfm   200, 250, irand1, irand2, 1, 1, 1
kdeclick  linseg    0, 0.2, 0.5, p3-0.4, 0.5, 0.2, 0

          outch     1, a1*kdeclick
          outch     2, a2*kdeclick

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0 1 0 0.5 0 0.2

i 1 0 1
i 1 + 1
i 1 + 1
i 1 + 1

e
</CsScore>
</CsoundSynthesizer>
