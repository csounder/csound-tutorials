<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-comb-from-array-modern.csd: A Comb Filter Without a Delay Opcode
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode FDelay(sig:a, kg:k, del:i):a
  setksmps 1
  pos:k init 0
  size:i = del > 1 / sr ? round(del * sr) : 1
  adelay:a[] init size
  kg = abs(kg) < 1 ? kg : 0
  ay:a = sig + adelay[pos] * kg
  xout adelay[pos]
  adelay[pos] = ay
  pos = pos == size - 1 ? 0 : pos + 1
endop

instr 1
  if p4 == 0 then
  sig:a = diskin2:a("fox.wav", 1, 0, 1)
  else
  sig = mpulse(0.7 * p4, 0.5)
  endif
  aL:a = FDelay(sig, 0.7, 0.05)  // twenty repeats in a second: a low tone
  aR:a = FDelay(sig, 0.7, 0.0067)
  outs linenr:a(sig * 0.3 + aL * 0.3, 0.02, 0.3, 0.01), linenr:a(sig * 0.3 + aR * 0.3, 0.02, 0.3, 0.01)
endin
</CsInstruments>
<CsScore>
i 1 0 6 1
i 1 6 6 0
e
</CsScore>
</CsoundSynthesizer>
