<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-wobble-modern.csd: Live Code Synth: Wobble
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0
g_tri@global:i = ftgen(0, 0, 8192, -7, 0, 4096, 1, 4096, 0)

// Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
opcode declick(ain:a):a
  env:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
  xout ain * env
endop

// Wobble patched based on Jacob Joaquin's "Tempo-Synced Wobble Bass"
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 12    // Resonance, 0.5 to 24
  wob:k init 4     // Wobbles per second, 0.5 to 12
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  // ; modulation max
  mod:i = cps * 8

  klfo:k = oscili:k(1, wob, g_tri)

  sig:a = vco2(amp, cps * 2.018)
  sig += vco2(amp, cps, 10)
  sig = zdf_ladder(sig, limit:k((min:k(cps + (mod * klfo), 22000)) * bright, 20, 18000), res)
  sig *= expon(1, 8, 0.001)
  sig = declick(sig)

  aL:a, aR:a pan2 sig, kpan
  outs aL * 3.4, aR * 3.4
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 3.4, aR * 3.4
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
