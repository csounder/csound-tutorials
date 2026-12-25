<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-hybrid-reverb-modern.csd: Early Reflections and a Tail
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode HybridVerb(sig:a, rvt:k, kf:k, earl:k, kdiff:k, irf:i):a
  scal:k = 1 / (earl + kdiff)
  len:i = ftlen(irf)
  ert:i = len / sr
  rev:a = nreverb(sig, rvt, kf)
  cnv:a = dconv:a(sig, len, irf)
  fad:a = expseg:a(0.001, ert, 1, 1, 1)
  xout cnv * earl + rev * fad * kdiff * scal
endop

gNoise@global:i = ftgen(1, 0, 2048, 21, 3, 1)
gFade@global:i = ftgen(2, 0, 2048, 5, 1, 2048, 0.05)
giIR@global:i = ftgen(3, 0, 2048, 2, 0)
instr 1  // early reflections: noise that dies away
  kn:k = 0
  while kn < 2048 do
  tablew table:k(kn, gNoise) * table:k(kn, gFade) * 0.12, kn, giIR
  kn += 1
  od
  turnoff
endin

instr 2
  sig:a = diskin2:a("fox.wav", 1, 0, 1) * linseg:k(1, p3 - 4, 1, 0.05, 0, 1, 0)
  rev:a = HybridVerb(sig, p4, 0.4, p5, p6, giIR)
  outall (sig * 0.5 + rev * 0.6) * 0.83
endin
</CsInstruments>
<CsScore>
i 1 0   .1
i 2 .1  8  3 1  0  // early reflections only
i 2 8.1 9  3 .2 .5  // and the diffuse part
e
</CsScore>
</CsoundSynthesizer>
