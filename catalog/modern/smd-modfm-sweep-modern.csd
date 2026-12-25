<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-modfm-sweep-modern.csd: A Resonant Filter That Is None
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gimx@global:i = 14
gife@global:i = ftgen(3, 0, 131072, "exp", 0, -gimx, 1)

opcode ModFM(amp:k, kfo:k, kfc:k, kbw:k):a
  cor:i = 4.*exp(-1)
  k2:k = exp(-kfo / (0.29 * kbw * cor))
  kg2:k = 2 * sqrt(k2) / (1.-k2)
  ndx:k = kg2 * kg2 / (2 * gimx)
  aph:a = phasor:a(kfo)
  mod:a = tablei:a(aph, -1, 1, 0.25, 1)
  kf:k = kfc / kfo
  kfn:k = int(kf)
  ka:k = kf - kfn
  aexp:a = table:a(ndx * (1 - mod), gife, 1)
  car1:a = tablei:a(aph * kfn, -1, 1, 0.25, 1)
  car2:a = tablei:a(aph * (kfn + 1), -1, 1, 0.25, 1)
  sig:a = (ka * car2 + (1 - ka) * car1) * aexp
  xout sig * amp
endop

opcode ModFMOp(amp:k, aph:a, mod:a, kfo:k, kfc:k, kQ:k):a
  kbw:k = kfc / kQ
  cor:i = 4.*exp(-1)
  k2:k = exp(-kfo / (0.29 * kbw * cor))
  kg2:k = 2 * sqrt(k2) / (1.-k2)
  ndx:k = kg2 * kg2 / (2.*gimx)
  kfn:k = kfc / kfo
  kn:k = int(kfn)
  ka:k = kfn - kn
  aexp:a = table:a(ndx * (1 - mod), gife, 1)
  cos1:a = tablei:a(aph * kn, -1, 1, 0.25, 1)
  cos2:a = tablei:a(aph * (kn + 1), -1, 1, 0.25, 1)
  acos:a = (ka * cos2 + (1 - ka) * cos1) * aexp
  xout amp * acos
endop

opcode Resonans(ka:k, kf:k, kc:k, kQ:k):a
  aph:a = phasor:a(kf)
  mod:a = tablei:a(aph, -1, 1, 0.25, 1)
  sig2:a = ModFMOp(ka, aph, mod, kf, kc, kQ)
  sig1:a = ModFMOp(ka, aph, mod, kf, kf, 1)
  xout sig2 + sig1
endop

instr 1
  ia:i = p4
  ifr:i = p5
  kc:k = linsegr:k(1000 + p5, 10, 3000 + p5, 0.3, 2000)
  kQ:k = 15
  sig1:a = Resonans(ia, ifr, kc, kQ)
  mix:a = linenr:a(sig1, 0.1, 0.1, 0.01)
  outall mix
endin
</CsInstruments>
<CsScore>
i 1 0.00  6 0.3 55
i 1 6.00  3 0.3 82.4
i 1 9.00  3 0.3 73.4
i 1 12.00 8 0.3 55
e
</CsScore>
</CsoundSynthesizer>
