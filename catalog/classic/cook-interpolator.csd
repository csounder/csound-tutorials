<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-interpolator.csd: One Sample in a Hundred
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         100
nchnls    =         2
0dbfs     =         1

          instr     1   ; Sample1 interpolator - Set kr to rate wanted

ilevl     =         p4  ; Output level

ain       soundin   "guitar.aif"
kin       downsamp  ain
aout      interp    kin
          outall    aout*ilevl

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl
i 1 0.00 1.47 1.00
e
</CsScore>
</CsoundSynthesizer>
