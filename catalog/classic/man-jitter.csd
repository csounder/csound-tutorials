<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-jitter.csd: Jitter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kamp      init      p4
kcpsmin   init      4
kcpsmax   init      8

kj2       jitter    kamp, kcpsmin, kcpsmax
aout      pluck     1, 200+kj2, 1000, 0, 1
aout      dcblock   aout  ; remove DC
          outs      aout*.88, aout*.88

          endin
</CsInstruments>
<CsScore>
i 1 0  15 2  ; a bit jitter
i 1 8  15 10  ; some more
i 1 16 15 20  ; lots more
e
</CsScore>
</CsoundSynthesizer>
