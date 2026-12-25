<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-fm-tom-modern.csd: FM Tom
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

opcode rescale(val:i, oldmin:i, oldmax:i, newmin:i, newmax:i):i

  oldrange:i = oldmax - oldmin
  newrange:i = newmax - newmin
  oldsize:i = val - oldmin

  xout (newrange / oldrange) * oldsize + newmin
endop

// ; Slightly modified toms from Hans Mickelson, 1999
opcode tomfm, a, iijjj
  amp:i, ifqc:i, hit0:i, fco0:i, rez0:i xin
  hit:i = hit0
  fco:i = fco0
  rez:i = rez0

  hit = ((hit == -1) ? 0.18 : hit)
  hit = hit + 0.01
  fco = ((fco == -1) ? 371 : 3000 * tanh(tanh(fco)))
  rez = ((rez == -1) ? 0.5 : rez)
  rez = rescale(rez, 0, 1, 5, 70)

  hamp:i = 120 * tanh(amp)

  fqc1:a = expseg:a(1.9, hit * 0.5 * abs(p3), 1.11, 0.2, 1) // Pitch bend
  afqc:a = fqc1 * fqc1                                    // Pitch bend squared
  amp1:a = expseg:a(0.00001, 0.001, 1, abs(p3) - 0.08, 0.04, 0.08 - 0.001, 0.000001)
  amp2:a = expseg:a(0.00001, 0.001, 1, abs(p3) * hit, 0.01) // Noise envelope
  rnd1:a = noise(hamp, 0.5)                               // Genrate noise
  arnd:a = rezzy(rnd1, fco, rez, 1)                       // High pass mode
  sig1:a = oscili:a(1, afqc * ifqc * (1 + arnd * amp2))
  sig2:a = oscili:a(1, afqc * ifqc * (1.11 + arnd * amp2)) // ,-1,-0.05;
  sig:a = ntrpol:a(sig1, sig2, linseg:k(0.5, 0.7, 0.9))
  aout:a = sig * amp * amp1                               // *adclck ; Apply amp envelope and declick
  aout = buthp(aout, 25)

  xout aout
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15                                        // Reverb, 0 to 1
  sig:a = tomfm(amp, cps, 0.18, 0.1, 0.5)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                                  // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    48 90
i 1  1   2    48 75
i 1  1.5 2    55 85
i 1  2   2    48 80
i 1  3   2    43 100
i 1  3.5 2    48 90
i 1  4   2    52 75
i 1  4.5 2    55 85
i 1  5   3    60 80
i 1  6   5    36 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
