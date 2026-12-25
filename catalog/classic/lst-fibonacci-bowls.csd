<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-bowls.csd: Pads, Low Tone and Crystal Bowls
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
; Ultra-rich, immersive space to meld nature and the FM sidebands
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.96, 3500
          outs      aRevL*.4, aRevR*.4

; Clear the global bus
gaToRevL  =         0
gaToRevR  =         0
          endin

; ; INSTRUMENT 2: THE ECO-SOUNDSCAPE (Sea, Filtered Wind, Crickets, Fire)
          instr     6
iDur      =         p3
kMasterEnv linsegr   0, 8, 1, 13, 0

; Balanced Nature Bed (Lowered slightly to let pads breathe)
kSeaLFO   oscil     0.4, 0.06
aPink     pinkish   0.08 * (0.5 + (kSeaLFO * 0.5))
aWhite    noise     0.02 * (0.3 + (kSeaLFO * 0.7)), 0
kCutLPF   =         200 + (kSeaLFO * 400)
aWaveL    butterlp  aPink + aWhite, kCutLPF
aWaveR    butterlp  aPink + aWhite, kCutLPF + 30

; Filtered Wind (Softer, airier)
aWindNoise pinkish   0.02
aWind1    reson     aWindNoise, 417, 30, 1
aWind2    reson     aWindNoise, 741, 25, 1
aWindMix  balance   (aWind1 + aWind2), aWindNoise

; Sacramental Fire
aCrackles dust2     0.15, 6
aTunedFire reson     aCrackles, 396, 15, 1
aFireBal  balance   aTunedFire, aCrackles
aFlames   butterlp  pinkish(0.05), 90
aFireMix  =         aFlames + aFireBal

; Output the organic soundstage
aL        =         (aWaveL + aWindMix * 0.3 + aFireMix * 0.2) * kMasterEnv
aR        =         (aWaveR + aWindMix * 0.3 + aFireMix * 0.15) * kMasterEnv
          outs      aL*.4, aR*.4
          endin

; ; INSTRUMENT 3: DISTANT FIBONACCI THUNDER (Low-frequency soft booms)
          instr     7
; Long, natural decay envelope for a rolling thunder clap
kEnv      linseg    0, 0.5, 1, 4, 0.3, 8, 0

; Generate dense rumble using dust and pink noise
aRumble   dust2     0.8, 40
aBody     pinkish   0.4

; Steep low-pass filter at 80Hz removes all harshness, leaving a distant "boom"
aThunder  butterlp  (aRumble + aBody) * kEnv, 80

; Pan slightly left-heavy for spatial realism
          outs      (aThunder * 0.25)*.4, (aThunder * 0.15)*.4

; Send heavily into the reverb pool to give it massive environmental distance
gaToRevL  =         gaToRevL + (aThunder * 0.8)
gaToRevR  =         gaToRevR + (aThunder * 0.7)
          endin

; ; INSTRUMENT 4: SACRED CRYSTAL BOWLS / PEDAL ENHANCER
          instr     8
iFreq     =         p4
; Pure, glass-like striking envelope
kEnv      expseg    0.001, 0.01, 0.05, p3 - 0.01, 0.001

; Pure sine wave with zero modulation to inject crystalline clarity
aSine     poscil    kEnv, iFreq

; Subtle panning LFO
kPan      oscil     0.5, 0.1

gaToRevL  =         gaToRevL + (aSine * (0.5 + kPan))
gaToRevR  =         gaToRevR + (aSine * (0.5 - kPan))
          endin

; ; INSTRUMENT 5: THE MOVING BASS & FIBONACCI FM-PAD
          instr     10
iFreq     =         p4
iCarNum   =         p5
iModNum   =         p6
iMaxIndex =         p7
iDur      =         p3

; 1. Golden Ratio Envelope: 13-second luxury fade-in, 21-second release
kAmpEnv   linsegr   0, 13, 0.05, 21, 0

; 2. Tamed Timbral Evolution (Keeps indices lower for a warmer, velvet tone)
kIndEnv   linseg    0, iDur / 2, 1.0, iDur / 2, 0
kIndex    =         1.0 + (kIndEnv * (iMaxIndex - 1.0))

; 3. Math-Locked Dual Modulator Calculations
iModFreq  =         iFreq * (iModNum / iCarNum)
kModDev   =         kIndex * iModFreq

; Left Channel Voice Engine
aModL     poscil    kModDev, iModFreq + 0.1
aCarL     poscil    kAmpEnv, iFreq + aModL

; Right Channel Voice Engine
aModR     poscil    kModDev, iModFreq - 0.1
aCarR     poscil    kAmpEnv, iFreq + aModR

; 4. Warm Dynamic Filter Sweep
kCutoff   =         iFreq * (1.2 + (kIndEnv * 1.5))
aFilterL  moogladder aCarL, kCutoff, 0.15
aFilterR  moogladder aCarR, kCutoff, 0.15

; Route the shifting pads entirely into the stereo reverb pool
gaToRevL  =         gaToRevL + aFilterL
gaToRevR  =         gaToRevR + aFilterR
          endin

; ; INSTRUMENT 6: EVOLVING SUB-BASS ANCHOR
          instr     11
; Ultra-smooth amplitude envelope
kAmp      linsegr   0, 8, 0.06, 13, 0

; The bass note shifts cleanly between 132 Hz and 176 Hz halfway through
kFreq     linseg    132, p3 / 2, 132, 2, 176, p3 / 2, 176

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

; Continuous Systems
i 5 0 90  ; Reverb matrix
i 6 0 75.4  ; Nature soundscape

; Moving Sub-Bass Anchor
i 11 0 75.4

; Distant Thunder Claps (Triggered precisely on Fibonacci structural markings)
;  Opcode  Inst  Start   Duration
i 7 6.8  12
i 7 17.8 12
i 7 46.6 12
i 7 75.4 12

; Crystal Bowls (Gently accentuating transitions to pull out the "pedal")
;  Opcode  Inst  Start   Duration  Freq
i 8 11   13  528
i 8 28.8 4.2 639
i 8 46.6 6.8 741

; Evolving Pad Score Block
;  Opcode  Inst  Start(Fib)  Dur(Fib)  Freq  CarRatio  ModRatio  MaxIndex
i 10 6.8 39.8 396 2 3 2
i 10 6.8 39.8 528 3 5 3

i 10 11 52.4 417 3 5 2
i 10 11 52.4 639 5 8 2

i 10 17.8 57.6 528 2 3 4
i 10 17.8 57.6 741 3 5 3
i 10 17.8 57.6 852 5 8 2
</CsScore>
</CsoundSynthesizer>
