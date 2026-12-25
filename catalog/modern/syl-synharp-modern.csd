<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-synharp-modern.csd: Live Code Synth: SynHarp
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// Synth Harp subtracitve Synth
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.3
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 0.5   // Resonance, 0.5 to 24
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = vco2(amp, cps)
  sig += vco2(amp, cps * 0.9993423423)
  sig += vco2(amp, cps * 1.00093029423048)

  oct:i = octcps(cps)

  sig = zdf_ladder(sig, limit:a((cpsoct(limit(linseg:a(oct + 4, 0.015, oct + 2, 0.2, oct), 4.25, 14))) * bright, 20, 18000), res)
  sig = zdf_2pole(sig, cps * 0.5, 0.5, 1)

  sig *= linen:a(1, 0.012, p3, 0.01)

  aL:a, aR:a pan2 sig, kpan
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL, aR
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
