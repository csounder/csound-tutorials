<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-ocean-and-sines.csd: Ocean and Three Sines
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; ; OCEAN WAVE GENERATOR (Pink-filtered White Noise)
; Ultra-slow LFO to mimic natural breath / ocean wave cycles (~12 seconds)
kWaveLFO  oscil     0.5, 0.08
kWaveAmp  =         0.05 + (kWaveLFO * 0.04)  ; Gentle volume swelling

; Generate raw white noise for the water texture
aNoise    noise     kWaveAmp, 0

; Dynamic low-pass filter: waves "open up" as they rush in, and muffle as they recede
kCutoff   =         300 + (kWaveLFO * 400)
aOcean    butterlp  aNoise, kCutoff

; ; A DRONE OF THREE SINES
; We weave an incredibly slow, gentle breathing envelope for the pads
kPadEnv   oscil     0.04, 0.04
kPadAmp   =         0.04 + kPadEnv

; Voice 1: 396 Hz
aSine1    poscil    kPadAmp, 396

; Voice 2: 528 Hz
aSine2    poscil    kPadAmp * 0.8, 528

; Voice 3: 639 Hz
aSine3    poscil    kPadAmp * 0.7, 639

; Mix the tones together safely
aPadMix   =         aSine1 + aSine2 + aSine3

; ; STEREO CHORUS & DEEP REVERB SPACE
; Immersive stereo widening using micro-delays
aModL     oscil     0.002, 0.2
aDelL     delayr    0.1
aChoL     deltapi   0.03 + aModL
          delayw    aPadMix

aModR     oscil     0.002, 0.15
aDelR     delayr    0.1
aChoR     deltapi   0.03 + aModR
          delayw    aPadMix

; Pass everything into a massive, cavernous space (reverbsc)
; Long decay time (0.92) to let the frequencies wash into one another smoothly
aRevL, aRevR reverbsc  aChoL, aChoR, 0.92, 8000

; ; FINAL MIX OUT
; Combine the ocean waves with the spatialized frequencies
aLeft     =         (aOcean * 0.7) + (aRevL * 0.6)
aRight    =         (aOcean * 0.7) + (aRevR * 0.6)

          outs      aLeft, aRight
          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; as long as you like
e
</CsScore>
</CsoundSynthesizer>
