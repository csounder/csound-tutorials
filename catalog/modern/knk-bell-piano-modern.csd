<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-bell-piano-modern.csd: Bell Piano
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

gcarfn@global:i = ftgen(0, 0, 512, 10, 1, 0, 0.05, 0, 0.01)

gmodfn@global:i = ftgen(0, 0, 512, 10, 1, 0.1, 0.3, 0.02, 0.1)

opcode bellpno, a, iiippj
  amp:i, frq:i, imod:i, ir1:i, ir2:i, vib0:i xin
  ivib:i = vib0
  ivib = (ivib == -1 ? 0.4 : ivib)
  fq2:i = frq * ir1
  fq1:i = frq * ir2

  kvib:k = vibr(linseg:k(0, 0.45, 0, 0.01, 4), 5, -1)

  env:a = transeg:a(amp, p3 - 0.01, -(p3 * amp), 0)
  dyn:a = transeg:a(fq2 * imod * amp, p3, -1, 0.0)

  amod:a = oscili:a(dyn, fq2, gmodfn)
  a1:a = oscili:a(amp * env, (fq1 + amod) + (kvib * ivib), gcarfn)

  xout a1
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15  // Reverb, 0 to 1
  mod:i = 2
  vib:i = 0.4
  sig:a = bellpno(amp, cps, mod, 1, 1, vib)
  aL:a = sig
  aR:a = sig
  outs aL * 3, aR * 3
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99            // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL * 3, aR * 3
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.8 60 90
i 1  0.4 0.8 64 75
i 1  0.8 0.8 67 85
i 1  1.2 1.2 72 80
i 1  1.8 0.8 71 100
i 1  2.2 0.8 67 90
i 1  2.6 0.8 65 75
i 1  3   1   62 85
i 1  3.6 3   60 80
i 1  3.6 3   64 100
i 1  3.6 3   67 90
i 1  3.6 3   76 75
i 99 0   9.1
e
</CsScore>
</CsoundSynthesizer>
