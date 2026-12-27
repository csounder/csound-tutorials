<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-gritty-fm-modern.csd: Gritty FM and VCO
// Steven Yi. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// ; global bus
gbusL@global:a init 0
gbusR@global:a init 0

instr S1
  freq:i = 200
  modfreq:i = freq * 3

  mod:k = oscili:k(modfreq * 3, modfreq)
  mod *= lfo(0.5, 0.3) + 0.5
  sig:a = vco2(1, freq + mod)
  sig += vco2(0.5, freq * 2 + mod * 0.5, 2, 0.25)

  sig = zdf_ladder(sig, cpsoct(10 + lfo(2, 0.1)), 0.5)

  sig *= 0.2

  gbusL = gbusL + sig
  gbusR = gbusR + sig

endin

instr S2
  freq:i = 800
  modfreq:i = freq * 5

  mod:k = oscili:k(modfreq * 3, modfreq)
  mod *= lfo(0.5, 0.3) + 0.5
  sig:a = vco2(1, freq + mod)
  sig += vco2(0.5, freq * 2 + mod * 0.5, 2, 0.25)

  sig = zdf_ladder(sig, cpsoct(10 + lfo(2, 0.1)), 0.5)

  sig *= 0.2

  gbusL = gbusL + sig
  gbusR = gbusR + sig

endin

instr S3
  ifreq:i = 1100
  modfreq:i = ifreq

  kfreq:k = ifreq * semitone(lfo(12, 0.1, 5))

  mod:k = oscili:k(modfreq * 2, modfreq)
  mod *= lfo(0.5, 0.3) + 0.5
  sig:a = vco2(1, kfreq + mod)
  sig += vco2(0.5, kfreq * 2 + mod * 0.5, 2, 0.25)

  sig = zdf_ladder(sig, cpsoct(9.5 + lfo(2, 1.734)), 0.5)

  sig *= 0.2

  gbusL = gbusL + sig
  gbusR = gbusR + sig

endin

instr Mixer
  a1:a = gbusL
  a2:a = gbusR

  ar1:a, ar2:a reverbsc a1, a2, 0.7, 10000

  a1 = ntrpol(a1, ar1, 0.2)
  a2 = ntrpol(a2, ar2, 0.2)

  outs a1, a2

  gbusL = 0
  gbusR = 0
endin
</CsInstruments>
<CsScore>
i "S1"    0  30
i "S2"    6  24
i "S3"    12 18
i "Mixer" 0  32
e
</CsScore>
</CsoundSynthesizer>
