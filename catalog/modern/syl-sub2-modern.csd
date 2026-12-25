<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-sub2-modern.csd: Live Code Synth: Sub2, Saws in Fifths
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
opcode declick(ain:a):a
  env:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
  xout ain * env
endop

// Subtractive Synth, two saws, fifth freq apart
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 5     // Resonance, 0.5 to 24
  ratio:k init 1.5 // Second oscillator, 0.5 to 3
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  cut:i = sr / 3
  sig:a = vco2(ampdbfs(-12), cps)
  sig += vco2(ampdbfs(-12), cps * ratio)
  sig = zdf_ladder(sig, limit:k((expon:k(cut, p3, 400)) * bright, 20, 18000), res)
  sig = declick(sig) * amp

  aL:a, aR:a pan2 sig, kpan
  outs aL * 3.5, aR * 3.5
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 3.5, aR * 3.5
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.6  48 90
i 1  0.6 0.6  55 75
i 1  1.2 0.6  60 85
i 1  1.8 0.6  63 80
i 1  2.4 0.6  67 100
i 1  3   0.6  72 90
i 1  3.6 0.6  70 75
i 1  4.2 1.2  67 85
i 1  5.6 3    48 80
i 1  5.6 3    60 100
i 1  5.6 3    63 90
i 1  5.6 3    67 75
i 99 0   11.1
e
</CsScore>
</CsoundSynthesizer>
