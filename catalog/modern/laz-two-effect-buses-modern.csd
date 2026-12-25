<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-two-effect-buses-modern.csd: Two Effects on an Array of Buses
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gabuss@global:a[] init 2

instr 1
  env:a = expseg:a(0.001, 0.01, 1, p3, 0.001)
  sig:a = oscili:a(env * p4, p5)
  outall sig * 3.6
  gabuss[p6] = sig * 0.5 + gabuss[p6]
  if times:i() < 16 then  // no new notes after 16 seconds
  schedule(1, 0.1, 0.3, rnd(0.1) * 0dbfs, 500 + gauss(100), int(rnd(1.99)))
  endif
endin

instr 100
  rev:a = reverb(gabuss[0], 3)
  outall rev * 3.6
  gabuss[0] = 0
endin

instr 101
  del:a = comb(gabuss[1], 4, 0.6)
  outall del * 3.6
  gabuss[1] = 0
endin
</CsInstruments>
<CsScore>
i 1   0 .5 .1 500 0
i 100 0 20
i 101 0 20
e
</CsScore>
</CsoundSynthesizer>
