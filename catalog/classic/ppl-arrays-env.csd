<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-arrays-env.csd: High Partials Die First
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; implement different duration for the partials

          instr     SendPartials

iBasePitch =         p4  ; midi note number
iVolumeDb =         p5   ; db

iBaseFreq mtof      iBasePitch
iFreqProps[] fillarray 1, 2, 3, 4, 5
iAmps[]   fillarray 0.5, 0.3, 0.2, 0.1, 0.1

; variations of the partial durations:
; 1 = all partial have the same duration
; 0.5 = higher partials have half the duration
iDurVar   =         0.5
iDurDiffStep =         (1-iDurVar)*p3 / (lenarray(iFreqProps)-1)

index     =         0
          while index < lenarray(iFreqProps) do

; frequency is now basefreq times proportion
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
kPchRnd   randi     1/10, 6, 2
aSine     poscil    aEnv*ampdb(aEnvRndDb), mtof(kPchRnd+ftom(iFreq))
          outs      aSine, aSine

          endin
</CsInstruments>
<CsScore>
i "SendPartials" 0 5 48 -6
</CsScore>
</CsoundSynthesizer>
