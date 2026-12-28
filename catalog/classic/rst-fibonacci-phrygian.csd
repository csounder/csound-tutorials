<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fibonacci-phrygian.csd: Dr.C: Phrygian and Fibonacci
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverbL init      0
gaReverbR init      0

; Lead - C:M = 1:1 (unison, pure)
          instr     1
iFreq     =         p4
iAmp      =         p5

kAmpEnv   expseg    1, 0.005, 1, 0.8, 0.0001, 1, 0.0001
kModEnv   expseg    1, 0.005, 1, 0.5, 0.0001, 1, 0.0001

kModIndex =         10 * kModEnv
aModulator poscil    kModIndex * iFreq, iFreq
aCarrier  poscil    kAmpEnv * iAmp, iFreq + aModulator

aL        =         aCarrier * 0.5
aR        =         aCarrier * 0.5

gaReverbL =         gaReverbL + aL * 0.3
gaReverbR =         gaReverbR + aR * 0.3

          outs      aL*.8, aR*.8
          endin

; Bass - C:M = 1:2 (octave, stable)
          instr     2
iFreq     =         p4
iAmp      =         p5

kAmpEnv   expseg    1, 0.01, 0.9, 3.5, 0.0001, 1, 0.0001
kModEnv   expseg    1, 0.01, 0.8, 2.0, 0.0001, 1, 0.0001

kModIndex =         5 * kModEnv
aModulator poscil    kModIndex * iFreq * 2, iFreq * 2
aCarrier  poscil    kAmpEnv * iAmp, iFreq + aModulator

aL        =         aCarrier * 0.6
aR        =         aCarrier * 0.6

gaReverbL =         gaReverbL + aL * 0.25
gaReverbR =         gaReverbR + aR * 0.25

          outs      aL*.8, aR*.8
          endin

; Chord - C:M = 2:3 (fifth-like, harmonic)
          instr     3
iFreq     =         p4
iAmp      =         p5

kAmpEnv   expseg    1, 0.01, 1, 2.0, 0.0001, 1, 0.0001
kModEnv   expseg    1, 0.01, 1, 1.2, 0.0001, 1, 0.0001

kModIndex =         7 * kModEnv
aModulator poscil    kModIndex * iFreq * 1.5, iFreq * 1.5
aCarrier  poscil    kAmpEnv * iAmp, iFreq + aModulator

aL        =         aCarrier * 0.5
aR        =         aCarrier * 0.5

gaReverbL =         gaReverbL + aL * 0.5
gaReverbR =         gaReverbR + aR * 0.5

          outs      aL*.8, aR*.8
          endin

; Pad - C:M = 3:5 (golden ratio approximation)
          instr     4
iFreq     =         p4
iAmp      =         p5

kAmpEnv   expseg    1, 0.02, 1, 6.0, 0.0001, 1, 0.0001
kModEnv   expseg    1, 0.02, 0.9, 4.0, 0.0001, 1, 0.0001

kModIndex =         6 * kModEnv
aModulator poscil    kModIndex * iFreq * 1.618, iFreq * 1.618
aCarrier  poscil    kAmpEnv * iAmp, iFreq + aModulator

aL        =         aCarrier * 0.5
aR        =         aCarrier * 0.5

gaReverbL =         gaReverbL + aL * 0.7
gaReverbR =         gaReverbR + aR * 0.7

          outs      aL*.8, aR*.8
          endin

; Drone - C:M = 5:8 (major sixth-like, complex spectra)
          instr     5
iFreq     =         p4
iAmp      =         p5

kAmpEnv   linseg    0, 0.5, 1, p3-1, 1, 0.5, 0

kModIndex =         4
aModulator poscil    kModIndex * iFreq * 1.6, iFreq * 1.6
aCarrier  poscil    kAmpEnv * iAmp, iFreq + aModulator

aL        =         aCarrier * 0.4
aR        =         aCarrier * 0.4

gaReverbL =         gaReverbL + aL * 0.8
gaReverbR =         gaReverbR + aR * 0.8

          outs      aL*.8, aR*.8
          endin

; Master reverb
          instr     99
aReverbL, aReverbR reverbsc  gaReverbL, gaReverbR, 0.88, 7000
          outs      aReverbL*.8, aReverbR*.8
          clear     gaReverbL, gaReverbR
          endin
</CsInstruments>
<CsScore>
; FIBONACCI STRUCTURE: 55 seconds total (Fibonacci number)
; Phrases: 0-3 (3s), 3-8 (5s), 8-16 (8s), 16-29 (13s), 29-50 (21s), 50-55 (5s coda)
; Hit points at Fibonacci positions: 1, 2, 3, 5, 8, 13, 21, 34 seconds

; Master reverb
i 99 0 40

; Phrygian scale from E: E=164.81 F=174.61 G=196.00 A=220.00 B=246.94 C=261.63 D=293.67

; PHRASE 1: 0-3s (Drone foundation)
i 5 0 40 82.41 0.18  ; E2 drone entire piece (55s = Fibonacci)

; PHRASE 2: 3-8s (5s - Pads emerge)
; Hit at t=3
i 4 3     8 164.81 0.25  ; E3
i 4 3.618 8 196.00 0.22  ; G3 (golden ratio delay)
i 4 4.236 8 261.63 0.20  ; C4

; PHRASE 3: 8-16s (8s - Bass and chords enter)
; Hit at t=8
i 2 8 5 82.41  0.28  ; E2 bass
i 3 8 5 164.81 0.30  ; Em chord
i 3 8 5 196.00 0.28
i 3 8 5 246.94 0.26
i 3 8 5 329.63 0.24

; Hit at t=13
i 2 13 3 98.00  0.28  ; G2 bass
i 3 13 5 196.00 0.30  ; G chord
i 3 13 5 246.94 0.28
i 3 13 5 293.67 0.26
i 3 13 5 392.00 0.24

i 4 13 8 196.00 0.22  ; G pad
i 4 14 8 293.67 0.20  ; D pad

; PHRASE 4: 16-29s (13s - Lead melody enters)
; Hit at t=16
i 2 16 3 87.31  0.28  ; F2 bass
i 3 16 5 174.61 0.30  ; F chord
i 3 16 5 220.00 0.28
i 3 16 5 261.63 0.26

; Lead melody (Fibonacci rhythm: 2, 1, 2, 3, 5 eighths)
i 1 16   1   329.63 0.32  ; E4 (2 eighths)
i 1 17   0.5 349.23 0.30  ; F4 (1 eighth)
i 1 17.5 1   392.00 0.34  ; G4 (2 eighths)
i 1 18.5 1.5 349.23 0.32  ; F4 (3 eighths)
i 1 20   2.5 329.63 0.35  ; E4 (5 eighths)

; Hit at t=21
i 2 21 5 82.41  0.28  ; E2 bass
i 3 21 8 164.81 0.32  ; Em chord - sustained
i 3 21 8 196.00 0.30
i 3 21 8 246.94 0.28
i 3 21 8 329.63 0.26

;   Fibonacci lead rhythm continues
i 1 21        1    392.00 0.34  ; G4
i 1 22.5      2    440.00 0.36  ; A4
i 1 25        3    493.88 0.38  ; B4
i 1 29        2    392.00 0.34  ; G4 (transition)

; PHRASE 5: 29-50s (21s - Climax and development)
; Hit at t=29
i 4 29 13 220.00 0.25  ; Am pad cluster
i 4 30 13 261.63 0.23
i 4 31 13 329.63 0.21
i 4 32 13 440.00 0.19

i 2 29 5 110.00 0.30  ; A2 bass
i 3 29 8 220.00 0.32  ; Am chord
i 3 29 8 261.63 0.30
i 3 29 8 329.63 0.28
i 3 29 8 440.00 0.26

; Fibonacci lead peak (higher register)
i 1         29   2    523.25  0.38  ; C5 (2)
i 1         31   1    587.33  0.40  ; D5 (1)
i 1         32   2    523.25  0.38  ; C5 (2)
i 1         34   3    493.88  0.36  ; B4 (3) - Hit at t=34

; Second wave
i 2 34 5 98.00  0.30  ; G2 bass (at Fibonacci t=34)
i 3 37 8 196.00 0.32  ; G chord
i 3 37 8 246.94 0.30
i 3 37 8 293.67 0.28
i 3 37 8 392.00 0.26

; Lead descent (Fibonacci: 5, 3, 2, 1)
i 1 37 2.5 587.33 0.38  ; D5 (5 eighths)

; Pad reinforcement

; Final lead phrase

; PHRASE 6: 50-55s (5s - Coda/Resolution)
; Hit at t=50

; Final pad wash (all 5 Phrygian chord tones)

e
</CsScore>
</CsoundSynthesizer>
