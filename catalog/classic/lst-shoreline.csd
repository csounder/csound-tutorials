<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-shoreline.csd: Shoreline with Changing Chords
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Frequencies Table
giSolfeggio ftgen     1, 0, 8, -2, 132, 396, 417, 528, 639, 741, 852

          instr     1
; ; ADVANCED STEREO OCEAN SHORELINE
; Master LFO for the rolling waves (approx. 14-second cycles)
kSeaLFO   oscil     0.5, 0.07

; Two different noise profiles for realistic texture
aPink     pinkish   0.15 * (0.5 + (kSeaLFO * 0.5))     ; Deep body of the wave
aWhite    noise     0.05 * (0.3 + (kSeaLFO * 0.7)), 0  ; The crashing foam

; Dynamic filters: opening up high frequencies as waves peak
kCutLPF   =         250 + (kSeaLFO * 450)
aWaveL    butterlp  aPink + aWhite, kCutLPF

; Slightly offset the right channel filter for realistic spatial movement
kCutRPF   =         220 + (kSeaLFO * 480)
aWaveR    butterlp  aPink + aWhite, kCutRPF

; ; EVOLVING GENERATIVE HARMONIES & DEEP BASS
; We track global time to smoothly transition chords every 16 seconds
kTime     timeinsts
kPhase    =         kTime % 64                         ; Loops a 64-second macro-composition cleanly

; 1. Sub-Bass Anchor (132 Hz)
kBassEnv  oscil     0.05, 0.02
aBass     poscil    kBassEnv, 132

; 2. Evolving Voice Chords (Smooth crossfading between intervals)
kEnvA     =         (kPhase < 32 ? 1.0 - (kPhase / 32.0) : 0.0)
kEnvB     =         (kPhase >= 16 && kPhase < 48 ? 1.0 - abs((kPhase - 32) / 16.0) : 0.0)
kEnvC     =         (kPhase >= 32 ? (kPhase - 32.0) / 32.0 : 0.0)

; Pad Voice A: 396 Hz & 528 Hz
aPadA1    poscil    0.03 * kEnvA, 396
aPadA2    poscil    0.02 * kEnvA, 528

; Pad Voice B: 417 Hz & 639 Hz
aPadB1    poscil    0.03 * kEnvB, 417
aPadB2    poscil    0.02 * kEnvB, 639

; Pad Voice C: 528 Hz & 741 Hz & 852 Hz
aPadC1    poscil    0.02 * kEnvC, 528
aPadC2    poscil    0.015 * kEnvC, 741
aPadC3    poscil    0.01 * kEnvC, 852

aPadMix   =         aBass + aPadA1 + aPadA2 + aPadB1 + aPadB2 + aPadC1 + aPadC2 + aPadC3

; ; SPATIAL LUXURY (CHORUS & REVERB)
; Gentle internal chorus to smear the digital edges of the sines
aModL     oscil     0.0015, 0.15
aDelL     delayr    0.1
aChoL     deltapi   0.04 + aModL
          delayw    aPadMix

aModR     oscil     0.002, 0.11
aDelR     delayr    0.1
aChoR     deltapi   0.04 + aModR
          delayw    aPadMix

; Massive, warm space (94% feedback decay, lower high-frequency cutoff)
aRevL, aRevR reverbsc  aChoL, aChoR, 0.94, 5000

; ; BALANCED MIX OUT
; We balance a heavy, sea presence with the lush, ambient chords
aOutL     =         (aWaveL * 0.85) + (aRevL * 0.45)
aOutR     =         (aWaveR * 0.85) + (aRevR * 0.45)

          outs      aOutL*7, aOutR*7
          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; as long as you like
e
</CsScore>
</CsoundSynthesizer>
