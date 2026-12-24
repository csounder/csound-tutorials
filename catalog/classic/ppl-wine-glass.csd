<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-wine-glass.csd: Wine Glass
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; now we use real spectra. wine glass ...

          instr     WineGlass

iBasePitch =         p4  ; midi note number
iVolumeDb =         p5   ; db

iBaseFreq mtof      iBasePitch
iFreqProps[] fillarray 1, 2.32, 4.25, 6.63, 9.38
iAmps[]   fillarray 1/2, 1/5, 1/9, 1/12, 1/19

iDurVar   =         0.5
iDurDiffStep =         (1-iDurVar)*p3 / (lenarray(iFreqProps)-1)

index     =         0
          while index < lenarray(iFreqProps) do

iFreq     =         iBaseFreq*iFreqProps[index]
iAmp      =         ampdb(iVolumeDb)*iAmps[index]
iDurDiff  =         iDurDiffStep*index

          schedule  "ReceivePartials", 0, p3-iDurDiff, iAmp, iFreq

index     +=        1

          od

          endin

          instr     ReceivePartials

iAmp      =         p4
iFreq     =         p5
iAttackTime random    1/1000, 3/1000
aEnv      transeg   0, iAttackTime, 4, iAmp, p3-iAttackTime, -4, 0
aEnvRndDb randi     2, 5, 2
kPchRnd   randi     1/10, 4, 2
aSine     poscil    aEnv*ampdb(aEnvRndDb), mtof(kPchRnd+ftom(iFreq))
          outs      aSine, aSine

          endin
</CsInstruments>
<CsScore>
i "WineGlass" 0 5 72 -6
</CsScore>
</CsoundSynthesizer>
