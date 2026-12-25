<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-phaser-from-allpass-modern.csd: Phaser from All-Pass Filters
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode AP(sig:a, kfr:k, kbw:k):a
  setksmps 1
  ad:a[] init 2
  kR:k = exp(-3.1415927 * kbw / sr)
  kw:k = 2 * cos(kfr * 2 * 3.1415927 / sr)
  kR2:k = kR * kR
  aw:a = sig + kR * kw * ad[0] - kR2 * ad[1]
  ay:a = aw - (kw / kR) * ad[0] + (1 / kR2) * ad[1]
  ad[1] = ad[0]
  ad[0] = aw
  xout ay
endop

opcode Phaser(as:a, kfr:k, kmin:k, kmax:k, kQ:k):a
  km:k = kmin < kmax ? kmin : kmax
  kmx:k = kmax > kmin ? kmax : kmin
  km = km > 0 ? km : 0
  kmx = kmx < sr / 2 ? kmx : sr / 2
  wdth:k = kmax / 4 - km
  kmd:k = oscili:k(wdth, kfr)
  kmd = km + (kmd + wdth) / 2
  as1:a = AP(as, kmd, kmd / kQ)
  as2:a = AP(as1, kmd * 2, kmd * 2 / kQ)
  as3:a = AP(as2, kmd * 4, kmd * 4 / kQ)
  xout as3 + as
endop

instr 1
  cps:k = cpsmidinn(p4)
  sig:a = vco2:a(0.25, cps) + vco2:a(0.2, cps * 1.5)
  sig = linenr:a(sig, 0.05, 0.3, 0.01)
  aph:a = Phaser(sig, p5, p6, p7, p8)
  outall (aph * 0.35) * 0.72
endin
</CsInstruments>
<CsScore>
i 1 0 7 45 .25 100 8000  1.5
i 1 7 8 38 .1  60  12000 4
e
</CsScore>
</CsoundSynthesizer>
