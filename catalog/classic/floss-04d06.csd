<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04d06.csd: FM Bell
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1    ; bell-like sound
kCarFreq  =         200  ; 200/280 = 5:7 -> inharmonic spectrum
kModFreq  =         280
kIndex    =         12
kIndexM   =         0
kMaxDev   =         kIndex*kModFreq
kMinDev   =         kIndexM * kModFreq
kVarDev   =         kMaxDev-kMinDev
aEnv      expseg    .001, 0.001, 1, 0.3, 0.5, 8.5, .001
aModAmp   =         kMinDev+kVarDev*aEnv
aModulator poscil    aModAmp, kModFreq, 1
aCarrier  poscil    0.3*aEnv, kCarFreq+aModulator, 1
          outs      aCarrier*2.8, aCarrier*2.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i 1 0 9
</CsScore>
</CsoundSynthesizer>
