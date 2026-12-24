<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-fltbank-modern.csd: Five Bells in Noise
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  ibw:i = 5
  // a1       oscil     30000, 1/1.3113, 1
  a1:a = rand:a(0.916)
  amp:k = expon:k(10, p3, 1)
  mov:k = randi:k(10, 20)
  af1:a = butterbp(a1, 500 + mov, ibw)
  af2:a = butterbp(a1, 1000 + mov, ibw)
  af3:a = butterbp(a1, 1200 + mov, ibw)
  af4:a = butterbp(a1, 1500 + mov, ibw)
  af5:a = butterbp(a1, 2000 + mov, ibw)
  outall (af1 + af2 + af3 + af4 + af5) * amp
endin
</CsInstruments>
<CsScore>
i 1 0 5
</CsScore>
</CsoundSynthesizer>
