<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-grain3-random.csd: Grain3 with Random Density and Phase
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; waveforms used for granulation
giBuzz    ftgen     1, 0, 4096, 11, 40, 1, 0.9

; window function - used as an amplitude envelope for each grain
; (bartlett window)
giWFn     ftgen     2, 0, 16384, 20, 3, 1

          instr     1
kCPS      =         100
kPhs      =         0
kFmd      transeg   0, 21, 0, 0, 10, 4, 15, 10, -4, 0
kPmd      transeg   0, 1, 0, 0, 10, 4, 1, 10, -4, 0
kGDur     =         0.8
kDens     =         20
iMaxOvr   =         1000
kFn       =         1
; print info. to the terminal
aSig      grain3    kCPS, kPhs, kFmd, kPmd, kGDur, kDens, iMaxOvr, kFn, giWFn, 0, 0
          outall    aSig*0.06
          endin
</CsInstruments>
<CsScore>
i 1 0 51
e
</CsScore>
</CsoundSynthesizer>
