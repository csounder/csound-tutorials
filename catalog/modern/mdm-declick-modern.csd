<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-declick-modern.csd: End without a Click
// Steven Yi. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

opcode declick_rel(rel:i, dec:i):a

  sig:a init 1

  if release() == 1 then
  // replace with whatever shape you like for release segment
  sig = linseg(1, rel - dec, 1, dec, 0)
  endif

  xout sig
endop

instr 1
  ifreq:i = cpsmidinn(p4)
  amp:i = ampdbfs(-12)

  // slow LFO for slight drift
  klfo:k = lfo(7, 0.05)

  // DADSR for vibrato
  dadsr:k = linsegr:k(0, 0.5, 0, 1, 1, 1, 1)
  vib:k = cent(dadsr * lfo(20, 4.7))

  kfreq:k = ifreq * cent(klfo) * vib

  sig:a = vco2(0.5, kfreq)
  // sleight detuning
  sig += vco2(0.25, kfreq * cent(10), 2, 0.4)

  sig *= amp

  env:a = transegr:a(0, 0.05, 0, 1, 3, -4.2, 0.5, 4, -4.2, 0)

  oct:i = octcps(ifreq)

  // modulated filter using base oct + env * key-tracked value
  sig = zdf_2pole(sig, limit(cpsoct(5.5 + env * (2 + (oct * 0.5))), 20, 18000), 0.5)

  sig *= declick_rel(4, 2)

  ga1 += sig
  ga2 += sig
endin

instr Mixer

  // amount to send to reverb
  amt:i = ampdbfs(-12)

  // pre-delay: 150ms
  a1:a = delay(ga1 * amt, 0.15)
  a2:a = delay(ga2 * amt, 0.15)

  a1, a2 reverbsc a1, a2, 0.88, 12000

  // sum dry + wet
  a1 += ga1
  a2 += ga2

  outs a1, a2
  clear ga1, ga2
endin

schedule("Mixer", 0, -1)
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
