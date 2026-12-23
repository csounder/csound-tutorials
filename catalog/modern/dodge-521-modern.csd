<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-521-modern.csd: Noise Band That Rises and Widens
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 0, 512, 1)
Tab4@global:i = ftgen(4, 0, 512, 5, 1, 512, 3)
Tab2@global:i = ftgen(2, 0, 512, 9, .5, 1, 0)

// FIG 5.21.orc

instr 1
  i1:i = 1 / p3
  a1:a = rand:a(p5)
  k1:k = oscil:k(1., i1, 4)
  k1 = k1 * p4
  k2:k = oscil:k(1.9, i1, 1)
  k2 = (k2 + 0.1) * k1
  a1 = reson(a1, k1, k2, 2, 0)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0.000 10.000 880 .397
</CsScore>
</CsoundSynthesizer>
