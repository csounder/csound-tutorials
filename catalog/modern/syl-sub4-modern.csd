<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-sub4-modern.csd: Live Code Synth: Sub4, Stab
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

// Subtractive Synth, detuned square/saw, stabby. Nice as a lead in octave 2, nicely grungy in octave -2, -1
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 5     // Resonance, 0.5 to 24
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = vco2(0.5, cps * 2)
  sig += vco2(0.5, cps * 2.01, 10)
  sig += vco2(1, cps, 10)
  sig += vco2(1, cps * 0.99)
  target:i = cps * 2
  sig = zdf_ladder(sig, limit:k((expseg:k(20000, 0.15, target, 0.1, target)) * bright, 20, 18000), res)
  sig = declick(sig) * amp * 0.15

  aL:a, aR:a pan2 sig, kpan
  outs aL * 4.9, aR * 4.9
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 4.9, aR * 4.9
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
