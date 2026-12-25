<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-supersaw-modern.csd: Live Code Synth: SuperSaw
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

// SuperSaw sound using 9 bandlimited saws (3 sets of detuned saws at octaves)
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  bright:k init 1  // Brightness, 0.2 to 3
  res:k init 0.5   // Resonance, 0.5 to 24
  det:k init 1     // Detune, 0 to 4
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = vco2(1, cps)
  sig += vco2(1, cps * cent(det * 9.0423))
  sig += vco2(1, cps * cent(det * -7.2143))

  sig += vco2(1, cps * cent(1200 + det * 6.2941))
  sig += vco2(1, cps * cent(1200 + det * -6.268))
  sig += vco2(1, cps * cent(1200))

  sig += vco2(1, cps * cent(2400 + det * 6.2941))
  sig += vco2(1, cps * cent(2400 + det * -6.268))
  sig += vco2(1, cps * cent(2400))

  sig *= 0.1
  cut:i = 16000
  sig = zdf_ladder(sig, limit:k((expseg:k(cut, p3 - 0.05, cut, 0.05, 200)) * bright, 20, 18000), res)
  sig *= amp
  sig = declick(sig)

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
