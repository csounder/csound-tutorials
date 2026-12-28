<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-dark-pad-modern.csd: Dr.C: Dark Pad
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gRvbL@global:a init 0
gRvbR@global:a init 0

// Dark evolving subtractive pad
// p4 = frequency (Hz), p5 = amplitude, p6 = pan (0..1)
instr 1
  Freq:i = p4
  Amp:i = p5
  iPan:i = p6

  // long amplitude envelope with built-in release
  Env:k = linsegr(0, 5, 1, 7, 0)

  // slowly wandering spline drift (unique per note) plus a slow LFO
  Drift:k = jspline(1, 0.04, 0.15)
  kLfo:k = poscil(1, 0.06 + iPan * 0.03)
  Cut:k = limit(500 * pow(2, Drift * 1.3 + kLfo * 0.4), 120, 3500)
  Res:k = 0.35 + 0.15 * (Drift * 0.5 + 0.5)

  // slow pulse-width motion on the square
  kPw:k = 0.5 + 0.35 * poscil(1, 0.05)

  // oscillators: detuned saws, PWM square, sub-octave
  SawA:a = vco2(0.30, Freq * 1.004, 0)
  SawB:a = vco2(0.30, Freq / 1.004, 0)
  aSq:a = vco2(0.20, Freq, 2, kPw)
  Sub:a = poscil(0.40, Freq * 0.5)

  Mix:a = SawA + SawB + aSq

  // two cascaded lowpass filters for a steep, dark rolloff
  aF1:a = moogladder(Mix, Cut, Res)
  aF2:a = butterlp(aF1, Cut * 2.5)

  // breathy noise layer, bandpassed and tracking the cutoff
  aNoise:a = rand(0.5)
  Air:a = butterbp(aNoise, limit(Cut * 1.6, 200, 6000), Cut * 0.8)
  Air = Air * 0.35

  Body:a = (aF2 + Sub * 0.8 + Air) * Env * Amp

  aL:a, aR:a pan2 Body, iPan
  outs aL, aR

  gRvbL += aL * 0.7
  gRvbR += aR * 0.7
endin

// Always-on reverb
instr 99
  OutL:a, OutR:a reverbsc gRvbL, gRvbR, 0.88, 5500
  outs OutL * 0.8, OutR * 0.8
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 99 0 34

//D minor 9  voicing, staggered entrances
i 1 0     20 73.42    0.30      0.50
i 1 2     18 110.00   0.25      0.35
i 1 4     16 174.61   0.20      0.65
i 1 6     14 261.63   0.16      0.25
i 1 8     12 329.63   0.12      0.75
e
</CsScore>
</CsoundSynthesizer>
