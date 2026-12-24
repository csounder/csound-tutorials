<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-sine-clouds.csd: Clouds of Glasses, Bowls and Plucks
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; now choose one of the new sounds (here WineGlass)
; and replay the cloud (end of workshop I) with it

          instr     Cloud

iMinDens  =         2
iMaxDens  =         7
iMinPitch =         40
iMaxPitch =         80
iMinVolDb =         -40
iMaxVolDb =         -10
iMinDur   =         1/3
iMaxDur   =         3

iFirstDens =         (iMinDens+iMaxDens) / 2
kDensity  init      iFirstDens

kNextEvent metro     kDensity
          if kNextEvent == 1 then
kPitch    random    iMinPitch, iMaxPitch
kVolume   random    iMinVolDb, iMaxVolDb
kDuration random    iMinDur, iMaxDur
          schedulek "WineGlass", 0, kDuration, kVolume, kPitch
kDensity  random    iMinDens, iMaxDens
          endif
          endin

          instr     WineGlass

iVolumeDb =         p4   ; db
iBasePitch =         p5  ; midi note number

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
          outs      aSine*2.8, aSine*2.8

          endin
</CsInstruments>
<CsScore>
i "Cloud" 0 30
</CsScore>
</CsoundSynthesizer>
