<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mathews-bank-modern.csd: Tune Pink Noise to Two Chords
// Topher Saunders. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Six resonant filters morph between two chords
// www.tophersaunders.com/wp
gpitchtable@global:i = ftgen(44, 0, -6, -2, 60, 65, 70, 75, 80, 85)
gmorph1@global:i = ftgen(4, 0, -6, -2, 60, 65, 70, 75, 80, 85)
gmorph2@global:i = ftgen(5, 0, -6, -2, 60, 64, 67, 71, 74, 79)
gftfn@global:i = ftgen(9, 0, 2, -2, gmorph1, gmorph2)
instr 1
  ain:a = pinkish(0.8)
  ftndx:k = line:k(0, p3, 1)
  ftmorf ftndx, gftfn, gpitchtable

  cf1:k = table:k(0, gpitchtable)
  a1:a = reson(ain, cpsmidinn(cf1), 15)
  cf2:k = table:k(1, gpitchtable)
  a2:a = reson(ain, cpsmidinn(cf2), 15)
  cf3:k = table:k(2, gpitchtable)
  a3:a = reson(ain, cpsmidinn(cf3), 15)
  cf4:k = table:k(3, gpitchtable)
  a4:a = reson(ain, cpsmidinn(cf4), 15)
  cf5:k = table:k(4, gpitchtable)
  a5:a = reson(ain, cpsmidinn(cf5), 15)
  cf6:k = table:k(5, gpitchtable)
  a6:a = reson(ain, cpsmidinn(cf6), 15)
  res:a = a1 + a2 + a3 + a4 + a5 + a6
  sig:a = balance(res, ain)
  sig = dcblock2(sig)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
