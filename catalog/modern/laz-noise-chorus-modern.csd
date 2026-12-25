<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-noise-chorus-modern.csd: Chorus with a Random Walk
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Chorus(sig:a, kf:k, kmin:k, kmax:k):a
  idel:i = 0.1
  im:i = 2 / sr
  km:k = kmin < kmax ? kmin : kmax
  kmx:k = kmax > kmin ? kmax : kmin
  kmx = (kmx < idel ? kmx : idel)
  km = (km > im ? km : im)
  wdth:k = kmx - km
  mod:a = randi:a(wdth, kf, 2, 1)
  mod = (mod + wdth) / 2
  dmp:a delayr idel
  adel:a = deltap3(mod + km)
  delayw sig
  xout adel + sig
endop

instr 1
  cps:k = cpsmidinn(p4)
  sig:a = vco2:a(0.25, cps) + vco2:a(0.2, cps * 1.5)
  sig = linenr:a(sig, 0.05, 0.3, 0.01)
  aL:a = Chorus(sig, p5, 0.01, p6)
  aR:a = Chorus(sig, p5 * 1.13, 0.012, p6 * 1.1)
  outs aL * 0.5, aR * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0 5 57 .001 .0101  // hardly any chorus
i 1 5 7 57 5    .02
i 1 5 7 64 5    .02
e
</CsScore>
</CsoundSynthesizer>
