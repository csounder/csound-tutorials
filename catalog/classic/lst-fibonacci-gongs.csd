<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-gongs.csd: Gongs in Fibonacci Time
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
; Soft master reverb pool for pads, bells, and gongs
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.95, 2500
          outs      aRevL, aRevR

; Clear the global bus
gaToRevL  =         0
gaToRevR  =         0
          endin

; ; INSTRUMENT 2: THE IMMERSIVE NATURE BED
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

; Output clean environment
aL        =         (aWaveL + aWindMix * 0.5 + aFireMix * 0.4 + aCrickBal * 0.3) * kMasterEnv
aR        =         (aWaveR + aWindMix * 0.5 + aFireMix * 0.3 + aCrickBal * 0.5) * kMasterEnv
          outs      aL, aR
          endin

; ; INSTRUMENT 3: ISOLATED DEEP THUNDER (Heavy Sub-Bass Rumble)
          instr     7
kEnv      linseg    0, 2.0, 1, 4, 0.4, 9.0, 0
aRumble   dust2     0.8, 45
aBody     pinkish   0.6

aLow1     butterlp  aRumble + aBody, 65
aLow2     butterlp  aLow1, 65
aThunSig  =         aLow2 * kEnv

aThunRevL, aThunRevR reverbsc  aThunSig, aThunSig, 0.85, 100

aOutL     =         (aThunSig * 0.5) + (aThunRevL * 0.4)
aOutR     =         (aThunSig * 0.4) + (aThunRevR * 0.4)

          outs      aOutL * 0.8, aOutR * 0.8
          endin

; ; INSTRUMENT 4: DISTANT GLOCKENSPIEL / SACRED PEDAL BELLS
          instr     8
iFreq     =         p4
; Pure, sweet, instant strike crystal bell envelope
kEnv      expseg    0.001, 0.005, 0.04, p3 - 0.005, 0.001
aSine     poscil    kEnv, iFreq
kPan      oscil     0.4, 0.05

gaToRevL  =         gaToRevL + (aSine * (0.5 + kPan))
gaToRevR  =         gaToRevR + (aSine * (0.5 - kPan))
          endin

; ; INSTRUMENT 9: SACRED WARM GONG TIMBRE (Additive Dynamic FM)
          instr     9
iFreq     =         p4    ; Grounded Solfeggio Fundamental
iDur      =         p3

; 1. Master Volume Envelope: Smooth, soft mallet strike (not harsh)
kAmpEnv   expseg    0.001, 0.15, 0.07, iDur - 0.15, 0.001

; 2. Metallic Blossom Modulation Envelope:
; The overtones explode and peak *after* the mallet hits (around 1.5 seconds in),
; replicating the chaotic phase-shifter bloom of a heavy wind gong.
kModEnv   expseg    1.0, 1.5, 3.8, iDur - 1.5, 1.0

; Main Complex Gong Body (Non-integer ratios create the metallic, rich jar)
aGongBody foscili   kAmpEnv, iFreq, 1.0, 1.414, kModEnv, 1

; Deep Sub-Bass Hum Component (Provides the physical warmth)
kHumEnv   expseg    0.001, 0.05, 0.05, iDur - 0.05, 0.001
aGongHum  poscil    kHumEnv, iFreq * 0.5

aSum      =         aGongBody + aGongHum

; Darken the gong tone slightly to keep it velvety and distant
aGongMix  butterlp  aSum, iFreq * 2.5

; Dynamic spatial panning (The gong washes slowly from left to right as it decays)
kPan      linseg    0.2, iDur * 0.4, 0.7, iDur * 0.6, 0.5

; Send into the stereo outputs and wash it deeply into the global master space
          outs      aGongMix * kPan, aGongMix * (1.0 - kPan)
gaToRevL  =         gaToRevL + (aGongMix * 0.4)
gaToRevR  =         gaToRevR + (aGongMix * 0.4)
          endin

; ; INSTRUMENT 5: THE RE-BALANCED DRIFTING SYNTH PADS
          instr     10
iVoiceID  =         p4
iCarNum   =         p5
iModNum   =         p6
iMaxIndex =         p7
iDur      =         p3

          if iVoiceID == 1 then
iVoiceGain =         0.014
iIndexCap =         iMaxIndex
          elseif iVoiceID == 2 then
iVoiceGain =         0.008
iIndexCap =         iMaxIndex * 0.8
          else
iVoiceGain =         0.002
iIndexCap =         1.15
          endif

kAmpEnv   linsegr   0, 13, iVoiceGain, 21, 0

; Step Sequencer Logic (Calculated at k-rate)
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

gaToRevL  =         gaToRevL + aFilterL
gaToRevR  =         gaToRevR + aFilterR
          endin

; ; INSTRUMENT 6: THE GROUNDING LOW BASS ANCHOR
          instr     11
kAmp      linsegr   0, 13, 0.055, 21, 0
kFreq     linseg    132, 144, 132, 13, 176, 144, 176
aBass     poscil    kAmp, kFreq
gaToRevL  =         gaToRevL + (aBass * 0.6)
gaToRevR  =         gaToRevR + (aBass * 0.6)
          endin
</CsInstruments>
<CsScore>
i 1999 0 94  ; stops after 94 seconds
; The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
; the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
; Master score: explicit fibonacci temporal orchestration
f 1 0 16384 10 1  ; Pure Sine Wave Table for Oscillators

; Continuous Systems
i 5 0 90
i 6 0 75.4

; Deep Bass Movement
i 11 0 75.4

; Heavy Isolated Thunder Points (Fibonacci Structural Nodes)
i 7 4.2  15
i 7 11   15
i 7 28.8 15
i 7 46.6 15
i 7 75.4 15

; Warm Bell / Glockenspiel Accents
;  Opcode  Inst  Start   Dur   Freq(Solfeggio)
i 8 6.8  8  528
i 8 17.8 8  639
i 8 28.8 10 741
i 8 46.6 12 852
i 8 75.4 15 528

; Gong Strikes (Interlocking Fibonacci Entrances)
;  Opcode  Inst  Start   Dur   Freq(Solfeggio Foundation)
i 9 2.6  5   296
i 9 11   6.8 396
i 9 17.8 6.8 417
i 9 46.6 11  528
i 9 75.4 6.8 396

;    Distant Drifting Fibonacci Pad Matrix Block
i 10 0       75.4     1         2   3      3
i 10 0       75.4     2         3   5      2
i 10 0       75.4     3         5   8      2
</CsScore>
</CsoundSynthesizer>
