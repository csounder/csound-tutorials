<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-bass-modern.csd: Live Code Synth: Bass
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
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 4     // Resonance, 0.5 to 24
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = vco2(amp, cps, 10)
  sig += vco2(amp * 0.25, cps * 0.9992342342, 10)
  sig += vco2(amp * 0.5, cps * 2.000234234)
  env:a = linseg:a(1, 0.2, 0.1, p3 - 0.2, 0) * 6
  sig = zdf_ladder(sig, limit:a((cpsoct(5 + env)) * bright, 20, 18000), res)

  sig *= linen:a(0.7, 0, p3, 0.01)

  aL:a, aR:a pan2 sig, kpan
  outs aL * 4, aR * 4
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 4, aR * 4
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4 36 90
i 1  0.5  0.2 36 75
i 1  0.75 0.2 48 85
i 1  1    0.4 36 80
i 1  1.5  0.4 39 100
i 1  2    0.4 31 90
i 1  2.5  0.2 36 75
i 1  2.75 0.2 43 85
i 1  3    0.9 34 80
i 1  4    0.4 36 100
i 1  4.5  0.2 36 90
i 1  4.75 0.2 48 75
i 1  5    0.4 36 85
i 1  5.5  0.4 39 80
i 1  6    0.4 41 100
i 1  6.5  0.4 43 90
i 1  7    2.5 36 75
i 99 0    12
e
</CsScore>
</CsoundSynthesizer>
