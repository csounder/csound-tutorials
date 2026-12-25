<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-lazy-dog-modern.csd: Lazy Dog
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gS_file@global:S = "fox.ats"
gPartials@global:i = ATSinfo(gS_file, 3)
gFilDur@global:i = ATSinfo(gS_file, 7)
gSine@global:i = ftgen(0, 0, 65536, 10, 1)

instr lazy_dog
  Lev1:k = randomi:k(0.2, 0.8, 0.2)
  Lev2:k = 1 - Lev1
  TimPnt:k = linseg:k(1.67, p3, gFilDur - 0.2)
  ATSbufread TimPnt, randi:k(0.1, 0.2, 0, 1), gS_file, int(gPartials / 4), 1, 3
  Cross:a = ATScross(TimPnt + randomi:k(0.01, 0.2, 0.1), 1, gS_file, gSine, Lev2, Lev1, int(gPartials / 4), 0, 2)
  outall Cross * 2
endin
</CsInstruments>
<CsScore>
i "lazy_dog" 0 40
e
</CsScore>
</CsoundSynthesizer>
