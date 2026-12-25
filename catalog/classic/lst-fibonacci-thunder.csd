<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-thunder.csd: Thunder, Bowls and Pads in Fibonacci Time
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Global audio routing to master space
gaToRevL  init      0
gaToRevR  init      0

; ; INSTRUMENT 1: THE REVERBERANT SACRED GEOMETRY (Continuous Space)
          instr     1999  ; the end
          event_i   "e", 0, 94
          endin

          instr     5
; Massive, immersive space to push the synth lines deep into the background
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.96, 3000
          outs      aRevL*1.7, aRevR*1.7

; Clear the global bus
gaToRevL  =         0
gaToRevR  =         0
          endin

; ; INSTRUMENT 2: THE IMMERSIVE NATURE BED (Strong & Rich Presence)
          instr     6
iDur      =         p3
kMasterEnv linsegr   0, 8, 1, 13, 0

; Rich Ocean Waves
kSeaLFO   oscil     0.4, 0.06
aPink     pinkish   0.22 * (0.5 + (kSeaLFO * 0.5))
aWhite    noise     0.05 * (0.3 + (kSeaLFO * 0.7)), 0
kCutLPF   =         250 + (kSeaLFO * 400)
aWaveL    butterlp  aPink + aWhite, kCutLPF
aWaveR    butterlp  aPink + aWhite, kCutLPF + 40

; Ethereal Solfeggio Wind
aWindNoise pinkish   0.05
aWind1    reson     aWindNoise, 417, 25, 1
aWind2    reson     aWindNoise, 741, 20, 1
aWindMix  balance   (aWind1 + aWind2), aWindNoise

; Fire
aCrackles dust2     0.25, 7
aTunedFire reson     aCrackles, 396, 15, 1
aFireBal  balance   aTunedFire, aCrackles
aFlames   butterlp  pinkish(0.12), 90
aFireMix  =         aFlames + aFireBal

; High Shimmer Crickets
aCrickNoise noise     0.008, 0
kClk      metro     20
kCrickPulse linseg    0, 0.002, 1, 0.003, 0
aCrickGated =         aCrickNoise * (kClk * kCrickPulse)
aCrickTune reson     aCrickGated, 852, 10, 1
aCrickBal balance   aCrickTune, aCrickGated

; Output a rich, clean environment
aL        =         (aWaveL + aWindMix * 0.5 + aFireMix * 0.4 + aCrickBal * 0.3) * kMasterEnv
aR        =         (aWaveR + aWindMix * 0.5 + aFireMix * 0.3 + aCrickBal * 0.5) * kMasterEnv
          outs      aL*1.7, aR*1.7
          endin

; ; INSTRUMENT 3: DISTANT THUNDER (Gently Tamed to Eliminate Out-of-Range Audio)
          instr     7
; Generous long, soft envelope window
kEnv      linseg    0, 1.5, 1, 4, 0.15, 9.5, 0

; Scaled down basic textures radically to prevent internal distortion
aRumble   dust2     0.3, 25
aBody     pinkish   0.15
aSum      =         aRumble + aBody

; Strictly low-pass to extract sub-bass energy
aLowThun  butterlp  aSum, 70
aThunder  =         aLowThun * kEnv

; Safe master scaling directly to stereo outputs
          outs      (aThunder * 0.12)*1.7, (aThunder * 0.08)*1.7

; Balanced send down into the global reverb matrix
gaToRevL  =         gaToRevL + (aThunder * 0.25)
gaToRevR  =         gaToRevR + (aThunder * 0.22)
          endin

; ; INSTRUMENT 4: DISTANT GLOCKENSPIEL / SACRED PEDAL ACCENTS
          instr     8
iFreq     =         p4
kEnv      expseg    0.001, 0.01, 0.03, p3 - 0.01, 0.001
aSine     poscil    kEnv, iFreq
kPan      oscil     0.5, 0.08

gaToRevL  =         gaToRevL + (aSine * (0.5 + kPan))
gaToRevR  =         gaToRevR + (aSine * (0.5 - kPan))
          endin

; ; INSTRUMENT 5: THE DISTANT, DRIFTING FIBONACCI SYNTH VOICE
          instr     10
iVoiceID  =         p4
iCarNum   =         p5
iModNum   =         p6
iMaxIndex =         p7
iDur      =         p3

kAmpEnv   linsegr   0, 13, 0.006, 21, 0

; Step Sequencer Logic (Calculated safely at k-rate)
          if iVoiceID == 1 then
kTargetFreq linseg    396, 55, 396, 13, 417, 89, 417, 13, 528, 207, 528
          elseif iVoiceID == 2 then
kTargetFreq linseg    528, 89, 528, 13, 396, 55, 396, 13, 639, 207, 639
          else
kTargetFreq linseg    639, 34, 639, 13, 741, 144, 741, 13, 852, 173, 852
          endif

kFreq     portk     kTargetFreq, 13.0

; Timbral Index Evolution
kIndEnv   linseg    0, iDur / 2, 1.0, iDur / 2, 0
kIndex    =         1.0 + (kIndEnv * (iMaxIndex - 1.0))

kModFreq  =         kFreq * (iModNum / iCarNum)
kModDev   =         kIndex * kModFreq

; Stereo Multi-Voice Engine
aModL     poscil    kModDev, kModFreq + 0.15
aCarL     poscil    kAmpEnv, kFreq + aModL

aModR     poscil    kModDev, kModFreq - 0.15
aCarR     poscil    kAmpEnv, kFreq + aModR

; Soft Moog Filter Sweep
kCutoff   =         kFreq * (1.2 + (kIndEnv * 1.5))
aFilterL  moogladder aCarL, kCutoff, 0.25
aFilterR  moogladder aCarR, kCutoff, 0.25

; Route exclusively into the deep background reverb pool
gaToRevL  =         gaToRevL + aFilterL
gaToRevR  =         gaToRevR + aFilterR
          endin

; ; INSTRUMENT 6: THE GROUNDING LOW BASS ANCHOR
          instr     11
kAmp      linsegr   0, 13, 0.025, 21, 0

; Bass note shifts beautifully from 132Hz to 176Hz halfway through the piece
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
; Master score: explicit fibonacci temporal orchestration

; Continuous Environmental Systems
i 5 0 90
i 6 0 75.4

; Deep Bass Movement
i 11 0 75.4

; Distant Thunder Points (Fibonacci Structural Nodes)
i 7 4.2  15
i 7 11   15
i 7 28.8 15
i 7 46.6 15
i 7 75.4 15

;   Pedal Accent Bells
i 8 6.8   8      528
i 8 17.8  8      639
i 8 46.6  8      741

; Distant Drifting Fibonacci Pad Matrix Block
;  Opcode  Inst  Start   Dur   VoiceID   CarRatio  ModRatio  MaxIndex
i 10 0 75.4 1 2 3 2
i 10 0 75.4 2 3 5 2
i 10 0 75.4 3 5 8 2
</CsScore>
</CsoundSynthesizer>
