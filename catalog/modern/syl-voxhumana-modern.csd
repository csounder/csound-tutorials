<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-voxhumana-modern.csd: Live Code Synth: Vox Humana
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  vib:k init 1     // Vibrato speed, 0.2 to 2
  depth:k init 1   // Vibrato depth, 0 to 3
  cut:k init 1986  // Cutoff (Hz), 300 to 8000
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  env:a = transegr:a(0, 0.453, 1, 1.0, 2.242, -1, 0)

  lfo_pulse_width:k = lfo(0.125, 5.72 * vib, 1)
  lfo_saw:k = lfo(0.021 * depth, 5.04 * vib, 1)
  lfo_pulse:k = lfo(0.013 * depth, 3.5, 1)

  saw:a = vco2(amp, cps * (1 + lfo_saw))
  pulse:a = vco2(amp, cps * (1.00004 + lfo_pulse), 2, 0.625 + lfo_pulse_width)

  aout:a = sum(saw, pulse) * 0.0625 * env

  keyfollow:i = 1 + exp((cps - 50) / 10000)

  aout = butterlp(aout, cut * keyfollow)

  aL:a, aR:a pan2 aout, kpan
  outs aL * 5.9, aR * 5.9
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 5.9, aR * 5.9
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 3.8  48 90
i 1  0 1.9  60 75
i 1  0 1.9  64 85
i 1  0 3.8  67 80
i 1  2 1.9  62 100
i 1  2 1.9  65 90
i 1  4 3.8  43 75
i 1  4 1.9  59 85
i 1  4 1.9  62 80
i 1  4 3.8  67 100
i 1  6 1.9  60 90
i 1  6 1.9  64 75
i 1  8 4    48 85
i 1  8 4    60 80
i 1  8 4    64 100
i 1  8 4    72 90
i 99 0 14.5
e
</CsScore>
</CsoundSynthesizer>
