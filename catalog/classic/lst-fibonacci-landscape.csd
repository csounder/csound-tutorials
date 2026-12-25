<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-fibonacci-landscape.csd: Landscape in Fibonacci Time
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Global variables for reverb bus
gaToRevL  init      0
gaToRevR  init      0

; ; INSTRUMENT 1: THE OCEAN & BASE PADS (The Constant Matrix)
          instr     1999                          ; the end
          event_i   "e", 0, 94
          endin

          instr     1
; Ocean Engine
kSeaLFO   oscil     0.5, 0.07
aPink     pinkish   0.15 * (0.5 + (kSeaLFO * 0.5))
aWhite    noise     0.04 * (0.3 + (kSeaLFO * 0.7)), 0

kCutLPF   =         250 + (kSeaLFO * 450)
aWaveL    butterlp  aPink + aWhite, kCutLPF
aWaveR    butterlp  aPink + aWhite, kCutLPF + 30  ; Slight offset

; Evolving Pads Loop
kTime     timeinsts
kPhase    =         kTime % 64

aBass     poscil    0.04 * oscil(1, 0.02), 132    ; Deep Anchor

kEnvA     =         (kPhase < 32 ? 1.0 - (kPhase / 32.0) : 0.0)
kEnvB     =         (kPhase >= 16 && kPhase < 48 ? 1.0 - abs((kPhase - 32) / 16.0) : 0.0)
kEnvC     =         (kPhase >= 32 ? (kPhase - 32.0) / 32.0 : 0.0)

aPadA     =         poscil(0.03 * kEnvA, 396) + poscil(0.02 * kEnvA, 528)
aPadB     =         poscil(0.03 * kEnvB, 417) + poscil(0.02 * kEnvB, 639)
aPadC     =         poscil(0.02 * kEnvC, 741) + poscil(0.015 * kEnvC, 852)

aPadMix   =         aBass + aPadA + aPadB + aPadC

; Fade-in and fade-out envelope for the whole instrument
iDur      =         p3
kMasterEnv linsegr   0, 4, 1, 6, 0

; Output direct clean Sea and route Pads to spatial effects
          outs      (aWaveL * kMasterEnv)*5.1, (aWaveR * kMasterEnv)*5.1

gaToRevL  =         gaToRevL + (aPadMix * 0.4)
gaToRevR  =         gaToRevR + (aPadMix * 0.4)
          endin

; ; INSTRUMENT 2: THE SACRED WIND (Resonating at 741 Hz & 417 Hz)
          instr     2
; Instrument Time Envelopes (Fades in over 8s, out over 8s)
kEnv      linsegr   0, 8, 0.08, 8, 0

; Slow wind-gust fluctuation
kGust     oscil     0.5, 0.05
kCenterFreq =         500 + (kGust * 200)         ; Drifts naturally

aNoise    pinkish   kEnv

; Force the chaotic wind noise to strictly vibrate at Solfeggio tones
aRes1     reson     aNoise, 417, 15, 1            ; Resonates at 417 Hz
aRes2     reson     aNoise, 741, 10, 1            ; Resonates at 741 Hz

aWindMix  =         (aRes1 * 0.5) + (aRes2 * 0.5)
aWindBal  balance   aWindMix, aNoise              ; Match original volume profile

; Slow auto-panning across the wind landscape
kPan      oscil     0.5, 0.03
aL        =         aWindBal * (0.5 + kPan)
aR        =         aWindBal * (0.5 - kPan)

          outs      aL*5.1, aR*5.1

; Feed a piece of the wind into the master cavern
gaToRevL  =         gaToRevL + (aL * 0.3)
gaToRevR  =         gaToRevR + (aR * 0.3)
          endin

; ; INSTRUMENT 3: THE SACRED CRICKETS (Resonating at 852 Hz & 528 Hz)
          instr     3
kEnv      linsegr   0, 5, 0.03, 5, 0

; Crickets chirp via high-frequency pulse trains
kChirpRate oscil     1, 4                         ; Slower rhythmic pulsation
aPulse    mpulse    1, 0.04 + (kChirpRate * 0.01)

; Filter the raw pulses to create sharp, crisp body textures
aBody     butterhp  aPulse, 3000
aCrickets noise     0.1 * kEnv, 0
aGated    =         aCrickets * aBody

; Sharply tune the crickets to high frequencies
aTune1    reson     aGated, 528 * 2, 4, 1         ; Octave harmonic of 528 Hz
aTune2    reson     aGated, 852, 2, 1             ; Piercing 852 Hz

aCrickMix =         (aTune1 * 0.6) + (aTune2 * 0.4)
aCrickBal balance   aCrickMix, aGated

; Spatial separation (Left vs Right cricket positions)
          outs      (aCrickBal * 0.7)*5.1, (aCrickBal * 0.3)*5.1

gaToRevL  =         gaToRevL + (aCrickBal * 0.5)
gaToRevR  =         gaToRevR + (aCrickBal * 0.5)
          endin

; ; INSTRUMENT 4: THE SACRED SACRAMENTAL FIRE (Resonating at 396 Hz)
          instr     4
kEnv      linsegr   0, 6, 0.07, 6, 0

; Crackling embers are created via fast, sparse random impulses
aCrackles dust2     0.5, 12                       ; 12 crackles a second on average

; The low-frequency warm "thump" of the flames
aFlames   pinkish   0.15
aLowFlame butterlp  aFlames, 120

; Tune the sharp crackles to resonate purely at the Root (396 Hz)
aTunedEmbers reson     aCrackles, 396, 8, 1
aEmbersBal balance   aTunedEmbers, aCrackles

aFireMix  =         aLowFlame + (aEmbersBal * 0.4)
aFireOut  =         aFireMix * kEnv

          outs      (aFireOut * 0.4)*5.1, (aFireOut * 0.6)*5.1 ; Slightly offset panned right

gaToRevL  =         gaToRevL + (aFireOut * 0.2)
gaToRevR  =         gaToRevR + (aFireOut * 0.2)
          endin

; ; INSTRUMENT 5: THE GLOBAL REVERB MATRIX (Always Active)
          instr     5
; Capture the inputs, apply reverb, and clean the buffer paths
aRevL, aRevR reverbsc  gaToRevL, gaToRevR, 0.94, 6000
          outs      aRevL*5.1, aRevR*5.1

; Clear global mixing buses for the next k-cycle
gaToRevL  =         0
gaToRevR  =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 94  ; stops after 94 seconds
; The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
; the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
;  Opcode  Inst  StartTime   Duration
i 5 0 90  ; Reverb tail running past the master stop

i 1 0    75.4  ; The Ocean Base: Starts at 0, spans to full Fib number
i 2 6.8  39.8  ; The Wind: Enters at 34s, plays for 199s
i 4 11   64.4  ; The Fire: Enters at 55s, plays for 322s
i 3 28.8 33.2  ; Crickets: Enters at 144s, plays for 166s
</CsScore>
</CsoundSynthesizer>
