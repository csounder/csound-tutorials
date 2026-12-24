<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04d04.csd: FM with a Ratio of 3 to 2
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1
kCarFreq  =         660  ; 660:440 = 3:2 -> harmonic spectrum
kModFreq  =         440
kIndex    =         15   ; high Index.. try lower values like 1, 2, 3..
kIndexM   =         0
kMaxDev   =         kIndex*kModFreq
kMinDev   =         kIndexM * kModFreq
kVarDev   =         kMaxDev-kMinDev
kModAmp   =         kMinDev+kVarDev
aModulator poscil    kModAmp, kModFreq, 1
aCarrier  poscil    0.3, kCarFreq+aModulator, 1
          outs      aCarrier*2.8, aCarrier*2.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i 1 0 15
</CsScore>
</CsoundSynthesizer>
