<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-r.csd: Snapping Impulses
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; EXPERIMENT WITH SNAPPING IMPULSES THROUGH RESONATING FILTERS

gimaxamp  =         13

          instr     1
kenv      linseg    0, 0.1, 1, 0.1, 0, (p3 - 0.2), 0
aimp      rand      kenv

; k1            rand      200
; aimp          randh     1, k1

ares1     reson     aimp, 100, 50, 1
ares2     reson     aimp, 356, 50, 1
ares3     reson     aimp, 1020, 100, 1
ares4     reson     aimp, 4063, 100, 1

adry      =         (ares1 + ares2 + ares3 + ares4) * gimaxamp / 4
; arevb         reverb    adry, 0.5
; arev          =         arevb / 2.3
; display   arev, p3

; asig          =         (adry * 0.6) + (arev * 0.4)
asig      =         adry
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
f 1 0 513 10 1

i 1 0 2
i 1 1 2
e
</CsScore>
</CsoundSynthesizer>
