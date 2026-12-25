<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-pluck-snare-modern.csd: Snares from pluck
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 5, .001, 40, 1, 4056, .001)

gsig1@global:a init 0
gsig2@global:a init 0

instr 1
  // pluck

  env:i = 2
  amp:i = ampdb(p4)

  k2:k = poscil:k(amp, 1 / p3, env)

  meth:i = 4
  parm1:i = p6
  parm2:i = p7

  sig:a = pluck(k2, p5, 440, 0, meth, parm1, parm2)

  // pan
  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 sig, ipan

  out1:a = clip(aL, 0, ampdb(80))  // limiter
  out2:a = clip(aR, 0, ampdb(80))

  outs out1 / 8856, out2 / 8856

  vincr gsig1, out1
  vincr gsig2, out2

endin

instr 2                            // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  a1:a = dcblock2(aL)
  a2:a = dcblock2(aR)

  outs a1 / 8856, a2 / 8856

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0   0.4  80 180 0.95 3
i 1 0.6 0.25 74 300 0.5  1.2
i 1 0.9 0.8  74 180 0.95 3
i 1 1.2 0.25 74 440 0.7  1
i 1 1.6 0.4  80 100 0.9  1
i 1 2.2 0.25 74 300 0.5  1.2
i 1 2.5 0.8  74 180 0.95 3
i 1 2.8 0.25 74 180 0.95 3
i 1 3.2 0.4  80 100 0.9  1
i 1 3.8 0.25 74 300 0.5  1.2
i 1 4.1 0.8  74 180 0.95 3
i 1 4.4 0.25 74 440 0.7  1
i 1 4.8 0.4  80 100 0.9  1
i 1 5.4 0.25 74 300 0.5  1.2
i 1 5.7 0.8  74 180 0.95 3
i 1 6   0.25 74 440 0.7  1
i 1 6.4 0.4  80 100 0.9  1
i 1 7   0.25 74 300 0.5  1.2
i 1 7.3 0.8  74 180 0.95 3
i 1 7.6 0.25 74 440 0.7  1
i 1 8   0.4  80 100 0.9  1
i 1 8.6 0.25 74 180 0.95 3
i 1 8.9 0.8  74 180 0.95 3
i 1 9.2 0.25 74 440 0.7  1
i 2 0   14
e
</CsScore>
</CsoundSynthesizer>
