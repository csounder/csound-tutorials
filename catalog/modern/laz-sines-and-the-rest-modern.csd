<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-sines-and-the-rest-modern.csd: The Sines, and What They Leave Over
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gCos@global:i = ftgen(1, 0, 16384, 11, 1)

opcode Residual(ain:a, thr:k, siz:i, hsiz:i, fcos:i):(a, a)
  del:i = siz - hsiz * (siz / (2 * hsiz) - 1)
  ffr:f, fphs:f pvsifd ain, siz, hsiz, 1
  ftrk:f = partials(ffr, fphs, thr, 1, 1, 500)
  aout:a = sinsyn(ftrk, 2, 500, fcos)
  asd:a delayr del / sr
  sig:a = deltapn(del)
  delayw ain
  env:a = linsegr:a(0, del / sr, 0, 1 / sr, 1, 1, 1)
  xout aout * env - sig, aout
endop

instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)
  res:a, asin:a Residual sig, 0.003, 1024, 256, gCos
  kn:k = floor(timeinsts:k() / 5.5)
  aout:a = kn == 0 ? asin : res * 2  // first the sines, then what they leave over
  outall aout * 0.8 * linenr:k(1, 0.05, 0.2, 0.01)
endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
