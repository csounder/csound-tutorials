<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-recursive-eq-modern.csd: A Graphic Equalizer that Calls Itself
// Victor Lazzarini. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Eq, a, aiipp
  as1:a, freq:i, itab:i, bnd:i, cnt:i xin
  nxtf:i = freq * 2^(1 / 3)
  if (cnt >= bnd) goto bank
  if (nxtf > sr / 2) goto bank
  as1 = Eq(as1, nxtf, itab, bnd, cnt + 1)
bank:
  kgain:k = table:k(bnd - cnt, itab)
  ibw:i = freq / 1.5
  as1 = eqfil(as1, freq, ibw, kgain)
  xout as1
endop

instr 1
  lowest:i = 100
  maxbands:i = 24
  itab:i = ftgen(0, 0, 32, -7, 1, 10, 0.5, 10, 1, 4, 1)
  a1:a = diskin2:a("mu_Perotin.wav", 1)
  a2:a = Eq(a1, lowest, itab, maxbands)
  outall a2 * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
