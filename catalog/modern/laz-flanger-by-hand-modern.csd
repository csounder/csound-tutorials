<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-flanger-by-hand-modern.csd: Flanger
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Flanger(sig:a, kf:k, kmin:k, kmax:k, kg:k):a
  setksmps 2
  del:i = 0.01
  im:i = 1 / kr
  km:k = kmin < kmax ? kmin : kmax
  kmx:k = kmax > kmin ? kmax : kmin
  kmx = (kmx < del ? kmx : del)
  km = (km > im ? km : im)
  wdth:k = kmx - km
  mod:a = oscili:a(wdth, kf)
  mod = (mod + wdth) / 2
  dmp:a delayr del
  fln:a = deltap3(mod + km)
  delayw sig + fln * kg
  xout fln
endop

instr 1
  cps:k = cpsmidinn(p4)
  sig:a = vco2:a(0.25, cps) + vco2:a(0.2, cps * 1.5)
  sig = linenr:a(sig, 0.05, 0.3, 0.01)
  afl:a = Flanger(sig, p5, 0.0005, 0.007, p6)
  outall (sig * 0.6 + afl * 0.6) * 0.67
endin
</CsInstruments>
<CsScore>
i 1 0 7 45 .3  .3
i 1 7 7 45 .12 .85
e
</CsScore>
</CsoundSynthesizer>
