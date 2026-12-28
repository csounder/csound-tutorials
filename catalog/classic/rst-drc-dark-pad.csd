<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-dark-pad.csd: Dr.C: Dark Pad
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaRvbL    init      0
gaRvbR    init      0

; Dark evolving subtractive pad
; p4 = frequency (Hz), p5 = amplitude, p6 = pan (0..1)
          instr     1
iFreq     =         p4
iAmp      =         p5
iPan      =         p6

; long amplitude envelope with built-in release
kEnv      =         linsegr(0, 5, 1, 7, 0)

; slowly wandering spline drift (unique per note) plus a slow LFO
kDrift    =         jspline(1, 0.04, 0.15)
kLfo      =         poscil(1, 0.06 + iPan * 0.03)
kCut      =         limit(500 * pow(2, kDrift * 1.3 + kLfo * 0.4), 120, 3500)
kRes      =         0.35 + 0.15 * (kDrift * 0.5 + 0.5)

; slow pulse-width motion on the square
kPw       =         0.5 + 0.35 * poscil(1, 0.05)

; oscillators: detuned saws, PWM square, sub-octave
aSawA     =         vco2(0.30, iFreq * 1.004, 0)
aSawB     =         vco2(0.30, iFreq / 1.004, 0)
aSq       =         vco2(0.20, iFreq, 2, kPw)
aSub      =         poscil(0.40, iFreq * 0.5)

aMix      =         aSawA + aSawB + aSq

; two cascaded lowpass filters for a steep, dark rolloff
aF1       =         moogladder(aMix, kCut, kRes)
aF2       =         butterlp(aF1, kCut * 2.5)

; breathy noise layer, bandpassed and tracking the cutoff
aNoise    =         rand(0.5)
aAir      =         butterbp(aNoise, limit(kCut * 1.6, 200, 6000), kCut * 0.8)
aAir      =         aAir * 0.35

aBody     =         (aF2 + aSub * 0.8 + aAir) * kEnv * iAmp

aL, aR    pan2      aBody, iPan
          outs      aL, aR

gaRvbL    +=        aL * 0.7
gaRvbR    +=        aR * 0.7
          endin

; Always-on reverb
          instr     99
aOutL, aOutR reverbsc  gaRvbL, gaRvbR, 0.88, 5500
          outs      aOutL * 0.8, aOutR * 0.8
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i 99 0 34

; D minor 9  voicing, staggered entrances
i 1 0     20 73.42    0.30      0.50
i 1 2     18 110.00   0.25      0.35
i 1 4     16 174.61   0.20      0.65
i 1 6     14 261.63   0.16      0.25
i 1 8     12 329.63   0.12      0.75
e
</CsScore>
</CsoundSynthesizer>
