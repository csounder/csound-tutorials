<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-fm-bass-modern.csd: FM Bass
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

opcode bassfm(amp:k, pit:k, mod:k):a
  fmndx:k = 100 * (2^mod) / pit  // richer harmonics with lower frequencies
  mndx:k = fmndx * transeg:k(1, limit(abs(p3), 0.5, 7), -3, 0.25)
  env:a = mxadsr:a(0.007, 0, 1, 0.2, 0, 0.1)
  res:a = foscili(amp, pit, 1, 1, mndx, -1)
  xout res * env
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  mod:k init 2                   // Modulation, 0 to 5
  send:k init 0.15               // Reverb, 0 to 1
  env:k = linen:k(amp, 0.02, p3, 0.08)
  kcps:k init icps
  sig:a = bassfm(env, kcps, mod)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                         // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4   36 90
i 1  0.5  0.2   36 75
i 1  0.75 0.2   48 85
i 1  1    0.4   36 80
i 1  1.5  0.4   39 100
i 1  2    0.4   31 90
i 1  2.5  0.4   36 75
i 1  3    0.4   43 85
i 1  3.5  0.9   34 80
i 1  4.5  0.4   36 100
i 1  5    0.2   48 90
i 1  5.25 0.4   36 75
i 1  5.75 0.4   39 85
i 1  6.25 0.4   41 80
i 1  6.75 0.4   43 100
i 1  7.25 3     36 90
i 99 0    12.75
e
</CsScore>
</CsoundSynthesizer>
