<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lyon-fmdemo.csd: foscil with a Moving Index
; Eric Lyon. From The Csound Catalog: Lyon Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CHEESY FM

; f1  0   4096 10 1
; i1  0   DUR FREQ AMP

          instr     1                                  ; ACCENT
icar      =         1.
icps      =         p4
imod      =         1.0 * icar
igain     =         p5 * .763
isust     =         p3 - .2
kenv      linseg    0, .1, igain, isust, igain, .1, 0
kindex    line      1, p3, 2.
kmod      line      icar, p3, icar * 2
afm       foscil    kenv, icps, icar, kmod, kindex, 1  ; SINE
          outall    afm
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 1 0 10 450 1
</CsScore>
</CsoundSynthesizer>
