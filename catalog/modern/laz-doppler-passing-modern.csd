<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-doppler-passing-modern.csd: Something Drives Past
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Doppler(sig:a, kp:k, imax:i):a
  ic:i = 344
  dmp:a delayr imax / ic
  dop:a = deltap3(a(kp) / ic)
  scal:k = kp > 1 ? 1 / kp : 1
  delayw sig * scal
  xout dop
endop

instr 1
  pos:k = abs(line:k(-p5, p3, p5)) + 2  // it comes, passes at 2 metres, and goes
  sig:a = vco2:a(0.4, p4) + vco2:a(0.4, p4 * 1.26)
  sig = butterlp(sig, 2500)
  dop:a = Doppler(sig, portk(pos, 0.03), p5 + 10)
  kpan:k = linseg:k(0, p3 * 0.4, 0.05, p3 * 0.2, 0.95, p3 * 0.4, 1)
  aL:a, aR:a pan2 dop * 1.5, kpan
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 6 330 90
i 1 6 9 220 120
e
</CsScore>
</CsoundSynthesizer>
