<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-in-motion.csd: Fibonacci Landscape in Motion
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Global audio routing to master space
gaToRevL  init      0
gaToRevR  init      0

; ; INSTRUMENT 1: THE REVERBERANT SACRED GEOMETRY (Continuous Space)
          instr     1999                  ; the end
          event_i   "e", 0, 94
          endin

          instr     5
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.95, 2500
          outs      aRevL, aRevR
gaToRevL  =         0
gaToRevR  =         0
          endin

; ; INSTRUMENT 2: THE IMMERSIVE, SPATIALLY MOVING NATURE BED
          instr     6
iDur      =         p3
kMasterEnv linsegr   0, 8, 1, 13, 0

; 1. SPATIAL OCEAN WAVES (Slowly surges and ebbs across the stage)
kSeaPanLFO oscil     0.5, 0.02            ; Very slow 50-second panorama cycle
kSeaPan   =         0.5 + kSeaPanLFO      ; Scales between 0.0 (Left) and 1.0 (Right)

aPink     pinkish   0.20 * (0.5 + (oscil(0.3, 0.06) * 0.5))
aWhite    noise     0.04 * (0.3 + (oscil(0.4, 0.07) * 0.7)), 0
kCutLPF   =         230 + (oscil(0.3, 0.05) * 350)
aWaveSig  butterlp  aPink + aWhite, kCutLPF

aWaveL    =         aWaveSig * sqrt(1 - kSeaPan)
aWaveR    =         aWaveSig * sqrt(kSeaPan)

; 2. DANCING FIRE (Erratic amplitude and random spatial jumps)
kFirePan  randi     0.4, 0.25, 0.5        ; Smooth random wandering
kFirePanClamped =         0.5 + kFirePan
kFireAmpMod randi     0.15, 1.5, 0.7      ; Amplitude fluctuation (flicker)

aCrackles dust2     0.22, 6
aTunedFire reson     aCrackles, 396, 15, 1
aFireBal  balance   aTunedFire, aCrackles
aFlames   butterlp  pinkish(0.10), 90
aFireSig  =         (aFlames + aFireBal) * (1.0 + kFireAmpMod)

aFireL    =         aFireSig * sqrt(1 - kFirePanClamped)
aFireR    =         aFireSig * sqrt(kFirePanClamped)

; 3. DRIFTING WIND & SHIMMER CRICKETS (Independent spatial drift)
kWindPan  oscil     0.3, 0.035, -1, 0.25  ; Out of phase pan
kWindPanC =         0.5 + kWindPan
aWindNoise pinkish   0.04
aWind1    reson     aWindNoise, 417, 25, 1
aWind2    reson     aWindNoise, 741, 20, 1
aWindSig  balance   (aWind1 + aWind2), aWindNoise

kCrickPan randi     0.5, 0.05             ; Ultra-slow cricket drift
kCrickPanC =         0.5 + kCrickPan
aCrickNoise noise     0.006, 0
kClk      metro     20
kCrickPulse linseg    0, 0.002, 1, 0.003, 0
aCrickGated =         aCrickNoise * (kClk * kCrickPulse)
aCrickTune reson     aCrickGated, 852, 10, 1
aCrickSig balance   aCrickTune, aCrickGated

; Final Mix Synthesis with dynamic stereo spatial tracking
aL        =         (aWaveL + aFireL * 0.4 + (aWindSig * sqrt(1 - kWindPanC)) * 0.4 + (aCrickSig * sqrt(1 - kCrickPanC)) * 0.25) * kMasterEnv
aR        =         (aWaveR + aFireR * 0.3 + (aWindSig * sqrt(kWindPanC)) * 0.4 + (aCrickSig * sqrt(kCrickPanC)) * 0.35) * kMasterEnv
          outs      aL, aR
          endin

; ; INSTRUMENT 3: ISOLATED DEEP THUNDER (Changes location each strike)
          instr     7
; p4: Random Pan position passed directly from the score
iPan      =         p4
; p5: Random Distance modifier (scales direct volume vs reverb send)
iDist     =         p5

kEnv      linseg    0, 2.0, 1, 4, 0.4, 9.0, 0
aRumble   dust2     0.8, 45
aBody     pinkish   0.6

aLow1     butterlp  aRumble + aBody, 65
aLow2     butterlp  aLow1, 65
aThunSig  =         aLow2 * kEnv

aThunRevL, aThunRevR reverbsc  aThunSig, aThunSig, 0.85, 100

; Balance direct sound and reverb based on localized distance parameter
aDirectL  =         aThunSig * sqrt(1 - iPan) * (1.0 - iDist)
aDirectR  =         aThunSig * sqrt(iPan) * (1.0 - iDist)

          outs      (aDirectL + aThunRevL * iDist) * 0.8, (aDirectR + aThunRevR * iDist) * 0.8
          endin

; ; INSTRUMENT 4: DISTANT SACRED PEDAL BELLS (Softened and Spatialized)
          instr     8
iFreq     =         p4
iPan      =         p5                    ; Assigned randomly per strike
iDistance =         p6                    ; Reverb mix depth

; Softened impact peak down to 0.015 for a delicate shimmer
kEnv      expseg    0.001, 0.01, 0.015, p3 - 0.01, 0.001
aSine     poscil    kEnv, iFreq

aDryL     =         aSine * sqrt(1 - iPan) * (1.0 - iDistance)
aDryR     =         aSine * sqrt(iPan) * (1.0 - iDistance)

          outs      aDryL, aDryR

; Send more to the global reverb the further away the bell is initialized
gaToRevL  =         gaToRevL + (aSine * iDistance * 0.5)
gaToRevR  =         gaToRevR + (aSine * iDistance * 0.5)
          endin

; ; INSTRUMENT 9: SACRED WARM GONG TIMBRE (Dynamic Positional Blossoming)
          instr     9
iFreq     =         p4
iDur      =         p3
iStartPan =         p5                    ; Strikes at a localized coordinate
iEndPan   =         p6                    ; Slowly drifts to an alternate coordinate
iDistance =         p7

kAmpEnv   expseg    0.001, 0.15, 0.06, iDur - 0.15, 0.001
kModEnv   expseg    1.0, 1.5, 3.5, iDur - 1.5, 1.0

aGongBody foscili   kAmpEnv, iFreq, 1.0, 1.414, kModEnv, 1

kHumEnv   expseg    0.001, 0.05, 0.04, iDur - 0.05, 0.001
aGongHum  poscil    kHumEnv, iFreq * 0.5
aSum      =         aGongBody + aGongHum
aGongMix  butterlp  aSum, iFreq * 2.2

; Real-time path trajectory across the soundstage
kPan      linseg    iStartPan, iDur, iEndPan

aDryL     =         aGongMix * sqrt(1 - kPan) * (1.0 - iDistance)
aDryR     =         aGongMix * sqrt(kPan) * (1.0 - iDistance)
          outs      aDryL, aDryR

gaToRevL  =         gaToRevL + (aGongMix * iDistance * 0.4)
gaToRevR  =         gaToRevR + (aGongMix * iDistance * 0.4)
          endin

; ; INSTRUMENT 5: THE DISTANT DRIFTING SYNTH PADS (Spatially Separated)
          instr     10
iVoiceID  =         p4
iCarNum   =         p5
iModNum   =         p6
iMaxIndex =         p7
iDur      =         p3

          if iVoiceID == 1 then
iVoiceGain =         0.012
iIndexCap =         iMaxIndex
kPadPan   oscil     0.3, 0.01, -1, 0.0    ; Voice 1 floats on Left field
          elseif iVoiceID == 2 then
iVoiceGain =         0.007
iIndexCap =         iMaxIndex * 0.8
kPadPan   oscil     0.2, 0.015, -1, 0.5   ; Voice 2 moves across Center
          else
iVoiceGain =         0.0015
iIndexCap =         1.12
kPadPan   oscil     0.4, 0.008, -1, 0.75  ; Voice 3 hangs broad Right field
          endif

kAmpEnv   linsegr   0, 13, iVoiceGain, 21, 0

          if iVoiceID == 1 then
kTargetFreq linseg    396, 55, 396, 13, 417, 89, 417, 13, 528, 207, 528
          elseif iVoiceID == 2 then
kTargetFreq linseg    528, 89, 528, 13, 396, 55, 396, 13, 639, 207, 639
          else
kTargetFreq linseg    639, 34, 639, 13, 741, 144, 741, 13, 852, 173, 852
          endif

kFreq     portk     kTargetFreq, 13.0

kIndEnv   linseg    0, iDur / 2, 1.0, iDur / 2, 0
kIndex    =         1.0 + (kIndEnv * (iIndexCap - 1.0))
kModFreq  =         kFreq * (iModNum / iCarNum)
kModDev   =         kIndex * kModFreq

aModL     poscil    kModDev, kModFreq + 0.12
aCarL     poscil    kAmpEnv, kFreq + aModL
aModR     poscil    kModDev, kModFreq - 0.12
aCarR     poscil    kAmpEnv, kFreq + aModR

kCutoff   =         kFreq * (1.1 + (kIndEnv * 1.1))
aFilterL  moogladder aCarL, kCutoff, 0.2
aFilterR  moogladder aCarR, kCutoff, 0.2

; Interweave structural spatial panning loops
kPanActual =         0.5 + kPadPan
gaToRevL  =         gaToRevL + (aFilterL * sqrt(1 - kPanActual))
gaToRevR  =         gaToRevR + (aFilterR * sqrt(kPanActual))
          endin

; ; INSTRUMENT 6: THE GROUNDING LOW BASS ANCHOR
          instr     11
kAmp      linsegr   0, 13, 0.050, 21, 0
kFreq     linseg    132, 144, 132, 13, 176, 144, 176
aBass     poscil    kAmp, kFreq
gaToRevL  =         gaToRevL + (aBass * 0.5)
gaToRevR  =         gaToRevR + (aBass * 0.5)
          endin
</CsInstruments>
<CsScore>
i 1999 0 94  ; stops after 94 seconds
; The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
; the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
; Master score: motion-enabled fibonacci temporal orchestration
f 1 0 16384 10 1

; Continuous Baselines
i 5  0 90
i 6  0 75.4
i 11 0 75.4

; Heavy Isolated Thunder Points (Varying location/distance parameters)
;  Opcode  Inst  Start   Dur   Pan-1   Distance[0-1 (Deep Wet)]
i 7 4.2  15 0.15 0.35
i 7 11   15 0.80 0.20
i 7 28.8 15 0.30 0.55
i 7 46.6 15 0.70 0.40
i 7 75.4 15 0.50 0.60

; Soft Pedal Bells (Randomized location map, softened amplitude)
;  Opcode  Inst  Start   Dur   Freq    Pan-1   Distance
i 8 6.8  8  528 0.25 0.65
i 8 17.8 8  639 0.75 0.45
i 8 28.8 10 741 0.10 0.70
i 8 46.6 12 852 0.90 0.30
i 8 75.4 15 528 0.45 0.55

; Moving Gongs (Sweeps smoothly between alternate points in space)
;  Opcode  Inst  Start   Dur   Freq    StartPan   EndPan   Distance
i 9 2.6  5   296 0.20 0.50 0.70
i 9 11   6.8 396 0.80 0.30 0.45
i 9 17.8 6.8 417 0.15 0.85 0.50
i 9 46.6 11  528 0.75 0.20 0.60
i 9 75.4 6.8 396 0.40 0.60 0.40

;    Distant Drifting Fibonacci Pad Matrix Block
i 10 0       75.4     1         2   3      3
i 10 0       75.4     2         3   5      2
i 10 0       75.4     3         5   8      2
</CsScore>
</CsoundSynthesizer>
