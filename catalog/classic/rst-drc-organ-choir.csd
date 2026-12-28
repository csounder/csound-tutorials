<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-organ-choir.csd: Dr.C: Organ Becomes Choir
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; Additive Organ-Choir
; ORGAN: 9 drawbar harmonics (16', 5-1/3', 8', 4', 2-2/3', 2', 1-3/5', 1-1/3', 1')
; CHOIR: detuned saws through vowel formant filters (a e i o u) + breath
; MORPH: equal-power crossfade organ <-> choir
giSine    ftgen     1, 0, 16384, 10, 1
; vowel formant tables (a e i o u), padded to 8 points for tablei
giF1      ftgen     2, 0, 8, -2, 800, 400, 350, 450, 325, 325, 325, 325
giF2      ftgen     3, 0, 8, -2, 1150, 1600, 1700, 800, 700, 700, 700, 700
giF3      ftgen     4, 0, 8, -2, 2900, 2700, 2700, 2830, 2530, 2530, 2530, 2530
; per-vowel loudness trim so every vowel sits at a similar level
giFg      ftgen     5, 0, 8, -2, 4.8, 2.8, 2.8, 2.1, 2.4, 2.4, 2.4, 2.4

gaDryL    init      0
gaDryR    init      0
gaRvbL    init      0
gaRvbR    init      0

; drawbar levels 0..1 (default: a warm 16'-8'-4'-2'-1' registration)
gkDb1     init      0.6
gkDb2     init      0.0
gkDb3     init      1.0
gkDb4     init      0.8
gkDb5     init      0.0
gkDb6     init      0.4
gkDb7     init      0.0
gkDb8     init      0.0
gkDb9     init      0.25

gkMorph   init      0    ; 0 = organ, 1 = choir
gkVowel   init      0    ; 0..4 = a e i o u
gkVib     init      0.4  ; vibrato depth
gkTrem    init      0.3  ; tremolo (rotary-style) depth
gkClick   init      0.3  ; key click
gkRvbSend init      0.5
gkDecay   init      0.88
gkLevel   init      0.5
giAttack  =         0.04
giRelease =         0.6

; Demo automation for the score: organ -> choir -> vowel sweep -> back to organ
          instr     90
gkMorph   =         linseg(0, 9, 0, 8, 1, 10, 1, 7, 0.1)
gkVowel   =         linseg(0, 17, 0, 4, 1, 4, 2, 4, 3, 4, 4, 1, 4)
gkVib     =         linseg(0.3, 9, 0.3, 8, 0.7, 17, 0.7)
          endin

; Voice (p4 = Hz, p5 = amp)
          instr     1
iFreq     =         p4
iAmp      =         p5

kEnv      =         linsegr(0, giAttack, 1, giRelease, 0)

; vibrato with a delayed onset, tremolo as a slow amplitude wobble
kVibEnv   =         linseg(0, 0.35, 0, 0.9, 1)
kVib      =         1 + kVibEnv * gkVib * 0.012 * poscil(1, 5.6)
kTrem     =         1 - gkTrem * 0.45 * (0.5 + 0.5 * poscil(1, 6.2))

; ORGAN: nine drawbar partials (skip any above 0.45 * sr)
iO1       =         (iFreq * 0.5 < 0.45 * sr) ? 1 : 0
iO2       =         (iFreq * 1.5 < 0.45 * sr) ? 1 : 0
iO3       =         (iFreq * 1   < 0.45 * sr) ? 1 : 0
iO4       =         (iFreq * 2   < 0.45 * sr) ? 1 : 0
iO5       =         (iFreq * 3   < 0.45 * sr) ? 1 : 0
iO6       =         (iFreq * 4   < 0.45 * sr) ? 1 : 0
iO7       =         (iFreq * 5   < 0.45 * sr) ? 1 : 0
iO8       =         (iFreq * 6   < 0.45 * sr) ? 1 : 0
iO9       =         (iFreq * 8   < 0.45 * sr) ? 1 : 0

aOrg      =         poscil(gkDb1 * iO1, iFreq * 0.5 * kVib, giSine)
aOrg      +=        poscil(gkDb2 * iO2, iFreq * 1.5 * kVib, giSine)
aOrg      +=        poscil(gkDb3 * iO3, iFreq * 1   * kVib, giSine)
aOrg      +=        poscil(gkDb4 * iO4, iFreq * 2   * kVib, giSine)
aOrg      +=        poscil(gkDb5 * iO5, iFreq * 3   * kVib, giSine)
aOrg      +=        poscil(gkDb6 * iO6, iFreq * 4   * kVib, giSine)
aOrg      +=        poscil(gkDb7 * iO7, iFreq * 5   * kVib, giSine)
aOrg      +=        poscil(gkDb8 * iO8, iFreq * 6   * kVib, giSine)
aOrg      +=        poscil(gkDb9 * iO9, iFreq * 8   * kVib, giSine)
aOrg      =         aOrg * 0.11

; key click: a short bright tick at note start
kClickEnv =         expseg(1, 0.018, 0.001, 1, 0.001)
aClick    =         poscil(kClickEnv * gkClick * 0.25, min(iFreq * 6, 9000), giSine)
aOrg      =         aOrg + aClick

; CHOIR: detuned saws -> three vowel formants
aSawA     =         vco2(0.5, iFreq * kVib * 1.0045, 0)
aSawB     =         vco2(0.5, iFreq * kVib / 1.0045, 0)
aSawC     =         vco2(0.4, iFreq * kVib, 0)
aSrc      =         (aSawA + aSawB + aSawC) * 0.4

kV        =         limit(gkVowel, 0, 4)
kF1       =         tablei(kV, giF1)
kF2       =         tablei(kV, giF2)
kF3       =         tablei(kV, giF3)
kFg       =         tablei(kV, giFg)

aFm1      =         reson(aSrc, kF1, 90, 1)
aFm2      =         reson(aSrc, kF2, 110, 1) * 0.5
aFm3      =         reson(aSrc, kF3, 140, 1) * 0.25

aBreath   =         butterbp(rand(0.5), kF2, kF2 * 0.5) * 0.06
aChoir    =         ((aFm1 + aFm2 + aFm3) * 0.5 + aBreath) * kFg

; morph (equal power), tremolo, envelope
kMo       =         cos(gkMorph * 1.5707963)
kCh       =         sin(gkMorph * 1.5707963)
aBody     =         (aOrg * kMo + aChoir * kCh) * kTrem * kEnv * iAmp

; gentle stereo width: opposite micro-delays on the two channels
aL        =         aBody
aR        =         vdelayx(aBody, 0.0009 + 0.0004 * poscil(1, 0.31), 0.01, 4)
gaDryL    +=        aL
gaDryR    +=        aR
gaRvbL    +=        aL * gkRvbSend
gaRvbR    +=        aR * gkRvbSend
          endin

; Master: reverb + soft clip
          instr     99
aRvL, aRvR reverbsc  gaRvbL, gaRvbR, gkDecay, 7000
aOutL     =         tanh((gaDryL + aRvL * 0.7) * gkLevel * 4.5)
aOutR     =         tanh((gaDryR + aRvR * 0.7) * gkLevel * 4.5)
          outs      aOutL, aOutR
          clear     gaDryL, gaDryR, gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i 99 0 36
i 90 0 36

; Dm9 (organ) -> Bbmaj7 (morphing to choir) -> A7sus/G (choir vowels) -> release
i 1 0   11 146.83 0.25
i 1 0   11 220.00 0.20
i 1 0   11 349.23 0.18
i 1 0   11 440.00 0.15
i 1 0.1 11 523.25 0.12

i 1 10 12 116.54 0.25
i 1 10 12 233.08 0.20
i 1 10 12 293.66 0.18
i 1 10 12 349.23 0.16
i 1 10 12 440.00 0.14

i 1 21 14 110.00 0.25
i 1 21 14 196.00 0.20
i 1 21 14 261.63 0.18
i 1 21 14 329.63 0.16
i 1 21 14 392.00 0.14
e
</CsScore>
</CsoundSynthesizer>
