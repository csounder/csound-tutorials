<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-single-sideband.csd: COSMO: Single Sideband
; Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    SSB, a, akkkk
aIn, kmodFreq0, kmodFreqMulti0, kbalance0, kmix0 xin
kmodFreq  =         kmodFreq0
kmodFreqMulti =         kmodFreqMulti0
kbalance  =         kbalance0
kmix      =         kmix0
kmodFreq  expcurve  kmodFreq, 30
kmodFreq  scale     kmodFreq, 30, 0.05
kmodFreqMulti scale     kmodFreqMulti, 100, 1
kmodFreq  *=        kmodFreqMulti
kbalance  limit     kbalance, 0, 1
kmix      limit     kmix, 0, 1
kmodFreq  port      kmodFreq, 0.1
iSine     ftgen     0, 0, 65536, 10, 1  ; sine
; single sideband modulation
aSin, aCos hilbert   aIn
aModSin   oscil     1, kmodFreq, iSine, 0.0
aModCos   oscil     1, kmodFreq, iSine, 0.25
aMod1     =         aSin * aModCos
aMod2     =         aCos * aModSin
aSum      =         aMod1 + aMod2
aDiff     =         aMod1 - aMod2
aAM       =         (aSum * sqrt(1-kbalance)) + (aDiff*sqrt(kbalance))
aOut      ntrpol    aIn, aAM, kmix
          xout      aOut
          endop

          instr     1
kFreq     init      0.35                ; Frequency, 0 to 1
kMulti    init      0.05                ; Multiply the frequency, 0 to 1
kBalance  init      0.5                 ; From upper to lower sideband, 0 to 1
kMix      init      1                   ; Mix, 0 to 1
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
aout      SSB       ain, kFreq, kMulti, kBalance, kMix
          outs      aout*0.417, aout*0.417
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
