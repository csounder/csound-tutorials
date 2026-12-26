<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-wobble-bass.csd: Wobble Bass Through Fourteen Filters
; Unknown author. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

gaOut     init      0
giSpb     init      0.45

; Filter types

          opcode    MultiFilter, a, akki
ain, kcfq, kres, iType xin

kType     init      iType
          if kType == 1 then
aout      moogladder ain, kcfq, kres
          elseif kType == 2 then
aout      moogvcf   ain, kcfq, kres
          elseif kType == 3 then
aout      lpf18     ain, kcfq, kres, 0.5
          elseif kType == 4 then
aout      bqrez     ain, kcfq, 99 * kres + 1
          elseif kType == 5 then
aout      clfilt    ain, kcfq, 0, 2
          elseif kType == 6 then
aout      butterlp  ain, kcfq
          elseif kType == 7 then
aout      lowres    ain, kcfq, kres
          elseif kType == 8 then
aout      rezzy     ain, kcfq, kres
          elseif kType == 9 then
aout, ahigh, aband svfilter  ain, kcfq, (499 / 10) * kres + 1  ; reScales to make it musical
          elseif kType == 10 then
aout      vlowres   ain, kcfq, kres, 2, 0
          elseif kType == 11 then
ahp, aout, abp, abr statevar  ain, kcfq, kres
          elseif kType == 12 then
aout      mvclpf1   ain, kcfq, kres
          elseif kType == 13 then
aout      mvclpf2   ain, kcfq, kres
          elseif kType == 14 then
aout      mvclpf3   ain, kcfq, kres
          else
aout      =         0
          endif
          xout      aout
          endop

          opcode    Wave, a, k
kcps      xin

asqr      vco2      1, kcps * 0.495, 10                        ; square
asaw      vco2      1, kcps * 1.005, 0                         ; wave
          xout      0.5 * (asqr + asaw)
          endop

          opcode    Filter, a, aiii
ain, iFilterType, iCoeff, iCps xin

iDivision =         1 / (iCoeff * giSpb)
kLfo      loopseg   iDivision, 0, 0, 0, 0.5, 1, 0.5, 0, 0
iBase     =         iCps
iMod      =         iBase * 9

kcfq      =         iBase + iMod * kLfo
kres      init      0.6

aout      MultiFilter ain, kcfq, kres, iFilterType
aout      balance   aout, ain

          xout      aout
          endop

          opcode    Reverb, aa, aaii
adryL, adryR, ifeedback, imix xin
awetL, awetR reverbsc  adryL, adryR, ifeedback, 10000

aoutL     =         (1 - imix) * adryL  + imix * awetL
aoutR     =         (1 - imix) * adryR  + imix * awetR

          xout      aoutL, aoutR
          endop

; bass instrument, gets triggered each time a note is pressed
          instr     1
iCoeff    =         .5                                         ; coeffSlider, 0.01 to 2
iCps      =         cpsmidinn(p4)
iFilterType =         1                                        ; filerTypeCombo, 1 to 14: MOOG_LADDER | MOOG_VCF | LPF18 | BQREZ | CLFILT | BUTTERLP | LOWRES | REZZY | SVFILTER | VLOWRES | STATEVAR | MVCLPF1 | MVCLPF2 | MVCLPF3

aWave     Wave      iCps
aOut      Filter    aWave, iFilterType, iCoeff, iCps

aEnv      madsr     0.01, 0, 1, 0.01

gaOut     =         (gaOut + aOut)*aEnv

          endin

          instr     Main
iVolume   =         0.5
iReverbFeedback =         0.3
iMixLevel =         p4

aoutL, aoutR Reverb    gaOut, gaOut, iReverbFeedback, iMixLevel
          outs      ((iVolume * aoutL))*.6, ((iVolume * aoutR))*.6

gaOut     =         0
          endin
</CsInstruments>
<CsScore>
i "Main" 0 14 0.35
; the fourth parameter is a reverb mix level
; i "PlayAll" 0 0 0.35

; uncomment to save output to wav files
; i "DumpAll" 0 0 0.35
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
