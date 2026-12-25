<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-while-partials-modern.csd: Three Partials in a Loop
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  apha:a init 0
  kph:k[] = fillarray:k(0, 0, 0)
  kamp:k[] = fillarray:k(1, 0.1, 0.5)
  kfr:k[] = fillarray:k(p5, p5 * 2.7, p5 * 3.1)
  cnt:k = 0
  sig:a = a(0)
  while cnt < lenarray(kph) && cnt < lenarray(kamp) && cnt < lenarray(kfr) do
  smp:k = 0
  kpha:k = kph[cnt]
  kf:k = kfr[cnt]
  while smp < ksmps do
  kpha += (2 * 3.1415927 * kf / sr) % (2 * 3.1415927)
  vaset(kpha, smp, apha)
  smp += 1
  od
  sig += kamp[cnt] * sin(apha)
  kph[cnt] = kpha
  cnt += 1
  od
  k1:k = expseg:k(p4, p3, 0.001 * p4)
  outall sig * k1
endin
</CsInstruments>
<CsScore>
i 1 0   1   .5 300
i 1 1   1.5 .5 225
i 1 2.5 1   .4 400
i 1 3.5 3   .5 150
e
</CsScore>
</CsoundSynthesizer>
