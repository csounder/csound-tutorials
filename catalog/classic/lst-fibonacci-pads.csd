<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-pads.csd: FM Pads in Fibonacci Time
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
; Ultra-rich, slow-moving space to meld the FM sidebands
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.95, 4500
          outs      aRevL*2.8, aRevR*2.8

; Clear the global bus
gaToRevL  =         0
gaToRevR  =         0
          endin

; ; INSTRUMENT 2: THE ECO-SOUNDSCAPE (Sea, Wind, Crickets, Fire)
          instr     6
; Capture structural duration
iDur      =         p3
kMasterEnv linsegr   0, 8, 1, 13, 0

; Balanced Nature Bed
kSeaLFO   oscil     0.5, 0.07
aPink     pinkish   0.12 * (0.5 + (kSeaLFO * 0.5))
aWhite    noise     0.03 * (0.3 + (kSeaLFO * 0.7)), 0
kCutLPF   =         250 + (kSeaLFO * 450)
aWaveL    butterlp  aPink + aWhite, kCutLPF
aWaveR    butterlp  aPink + aWhite, kCutLPF + 30

; Filtered Wind
aWindNoise pinkish   0.03
aWind1    reson     aWindNoise, 417, 20, 1
aWind2    reson     aWindNoise, 741, 15, 1
aWindMix  balance   (aWind1 + aWind2), aWindNoise

; Sacramental Fire
aCrackles dust2     0.3, 8
aTunedFire reson     aCrackles, 396, 12, 1
aFireBal  balance   aTunedFire, aCrackles
aFlames   butterlp  pinkish(0.08), 100
aFireMix  =         aFlames + aFireBal

; Output the organic soundstage
aL        =         (aWaveL + aWindMix * 0.4 + aFireMix * 0.3) * kMasterEnv
aR        =         (aWaveR + aWindMix * 0.4 + aFireMix * 0.2) * kMasterEnv
          outs      aL*2.8, aR*2.8
          endin

; ; INSTRUMENT 3: THE COMPLIMENTARY CHORUSING FIBONACCI FM-PAD
; p4 = Carrier Frequency (Tone)
; p5 = Fibonacci Ratio C:M Number 1 (e.g., 3)
; p6 = Fibonacci Ratio C:M Number 2 (e.g., 5)
; p7 = Peak Modulation Index Threshold (Fibonacci number, e.g., 5 or 8)
          instr     10
iFreq     =         p4
iCarNum   =         p5
iModNum   =         p6
iMaxIndex =         p7
iDur      =         p3

; 1. Golden Ratio Envelope: 13-second luxury fade-in, 21-second release
kAmpEnv   linsegr   0, 13, 0.04, 21, 0

; 2. Timbral Evolution: Replaced problematic oscil with an explicit linear arc
; Index starts at 0, climbs smoothly to maximum at mid-life, then returns to 0
kIndEnv   linseg    0, iDur / 2, 1.0, iDur / 2, 0
kIndex    =         1.0 + (kIndEnv * (iMaxIndex - 1.0))

; 3. Math-Locked Dual Modulator Calculations
iModFreq  =         iFreq * (iModNum / iCarNum)
kModDev   =         kIndex * iModFreq

; Left Channel Voice Engine
aModL     poscil    kModDev, iModFreq + 0.15
aCarL     poscil    kAmpEnv, iFreq + aModL

; Right Channel Voice Engine
aModR     poscil    kModDev, iModFreq - 0.15
aCarR     poscil    kAmpEnv, iFreq + aModR

; 4. Dynamic Fibonacci Filter Sweep
kCutoff   =         iFreq * (1.5 + (kIndEnv * 3))
aFilterL  moogladder aCarL, kCutoff, 0.25
aFilterR  moogladder aCarR, kCutoff, 0.25

; Route the shifting pads entirely into the stereo reverb pool
gaToRevL  =         gaToRevL + aFilterL
gaToRevR  =         gaToRevR + aFilterR
          endin
</CsInstruments>
<CsScore>
i 1999 0 94  ; stops after 94 seconds
; The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
; the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
; Master score: explicit fibonacci temporal orchestration

; Continuous Systems
i 5 0 90  ; Reverb matrix spans past the final pad tail
i 6 0 75.4  ; Nature soundscape runs exactly through the 377 frame

; Evolving Pad Score Block
;  Opcode  Inst  Start(Fib)  Dur(Fib)  Freq  CarRatio  ModRatio  MaxIndex
i 10 6.8 39.8 396 2 3 5
i 10 6.8 39.8 528 3 5 8

i 10 11 52.4 417 3 5 5
i 10 11 52.4 639 5 8 8

i 10 17.8 57.6 528 2 3 8
i 10 17.8 57.6 741 3 5 5
i 10 17.8 57.6 852 5 8 8
</CsScore>
</CsoundSynthesizer>
