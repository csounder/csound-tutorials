<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-basic-pm.csd: Basic PM
; François Pinot. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2
idur      =         p3
iamp      =         p4
icarcps   =         cpspch(p5)
iratio    =         p6
indxmul   =         p7 / 6.2831853  ; p7/(2*pi)
imodcps   =         icarcps / iratio

kndx      adsr      0.4, 0.5, 0.1, 0.05
; in Phase Modulation, modulation index is independant from modulator frequency
kmod      =         kndx * indxmul
amod      oscili    1, imodcps, 1
aphi      phasor    icarcps
aphi      =         frac(aphi + kmod*amod)
acar      tablei    aphi, 1, 1, 0, 1
kenv      adsr      0.1, 0.2, 0.8, 0.2
          outall    (iamp * kenv * acar)*2.6
          endin
</CsInstruments>
<CsScore>
; single sinewave
f 1 0 16384 10 1

;     dur  amp   pch    ratio  mul
i 2 0 1 .33 8.00 1.414 1.0
i 2 1 1 .33 8.04 2.0   2.0
i 2 2 1 .33 8.02 4.0   2.0
i 2 3 1 .33 7.07 4.0   4.0

e
</CsScore>
</CsoundSynthesizer>
