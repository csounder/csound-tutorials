<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-graphic-equalizer-modern.csd: Graphic Equalizer
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the gain of each of the eight bands, from low to high
gFlat@global:i = ftgen(1, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)
gPhone@global:i = ftgen(2, 0, 8, -2, 0.05, 0.05, 0.3, 2, 3, 1, 0.05, 0.05)
gSmile@global:i = ftgen(3, 0, 8, -2, 4, 3, 1, 0.3, 0.2, 0.5, 2, 4)

opcode Equaliser, a, akkkio
  sig:a, kmin:k, kmax:k, kQ:k, ifn:i, cnt:i xin
  end:i = ftlen(ifn)
  if cnt < end - 1 then
  sig = Equaliser(sig, kmin, kmax, kQ, ifn, cnt + 1)
  endif
  kf:k = kmin * (kmax / kmin)^(cnt / (end - 1))
  xout eqfil(sig, kf, kf / kQ, table:k(cnt, ifn))
endop

instr 1
  aL:a, aR:a diskin2 "808loop.wav", 1, 0, 1
  sig:a = (aL + aR) * 0.5
  aeq:a = Equaliser(sig, 60, 12000, 1.5, p4)
  outall (linenr:a(aeq, 0.01, 0.05, 0.01) * 0.5) * 0.39
endin
</CsInstruments>
<CsScore>
i 1 0   4.8 1
i 1 4.8 4.8 2
i 1 9.6 4.8 3
e
</CsScore>
</CsoundSynthesizer>
