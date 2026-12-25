<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-sub8-modern.csd: Live Code Synth: Sub8, Diode Ladder
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// Saturation using tanh
opcode saturate(sig:a, sat:k):a
  xout tanh(sig * sat) / tanh(sat)
endop

// Subtractive Synth, square + saw + tri, diode ladder filter
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 12    // Resonance, 0.5 to 16
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = vco2(amp, cps, 10)
  sig += vco2(amp * 0.5, cps * 2)
  sig += vco2(amp * 0.15, cps * 3.5, 12)

  env:a = expon:a(1, 0.15, 0.001)
  sig = saturate(sig, 10)
  sig = diode_ladder(sig, limit:a((4000 + env * 4000) * bright, 20, 18000), res)
  sig = zdf_2pole(sig, amp, 0.25, 1)
  sig *= linen:a(1, 0, p3, 0.001) * 0.5

  aL:a, aR:a pan2 sig, kpan
  outs aL * 3.6, aR * 3.6
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 3.6, aR * 3.6
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.6  36 90
i 1  0.6 0.6  43 75
i 1  1.2 0.6  48 85
i 1  1.8 0.6  51 80
i 1  2.4 0.6  55 100
i 1  3   0.6  60 90
i 1  3.6 0.6  58 75
i 1  4.2 1.2  55 85
i 1  5.6 3    36 80
i 1  5.6 3    48 100
i 1  5.6 3    51 90
i 1  5.6 3    55 75
i 99 0   11.1
e
</CsScore>
</CsoundSynthesizer>
