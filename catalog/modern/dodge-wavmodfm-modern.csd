<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-wavmodfm-modern.csd: Waveshaping, Ring Modulation and FM
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 256, 1, 256, .75)
Tab3@global:i = ftgen(3, 0, 512, 7, 1, 256, 0, 256, 1)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 256, 1, 0, -1, 256, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 1, 512, -1)
Tab6@global:i = ftgen(6, 0, 512, 10, 0, 1.5, .25, .1, .1, .4)

// waveshape mod from music 11 primer
// 9/13/89

instr 1
  k1:k = expseg:k(0.01, 0.2, 1, p3 - 0.4, 0.9, 0.2, 02)
  k2:k = oscil:k(1, 2 / p3, 3)
  a1:a = foscili(k1 * p4, p5, 5, 1.0005, k1 * 1.5, 1)
  a2:a = oscili:a(k1 * p4, p5, 6)
  outall a1 * k2 + a2 * (1 - k2)
endin
</CsInstruments>
<CsScore>
i 1 0  10 .229  100
i 1 .2 10 .114  141.4
i 1 .4 10 .0763 199.8
s
i 1 0    .2 .153 146.8
i 1 .2   .  .    196
i 1 .4   .  .    277.2
i 1 .6   .  .    207.6
i 1 .8   .  .    246.9
i 1 1    1  .    130.8
i 1 1.95 .1 .229 207.6
i 1 1.95 .1 .229 246.9
e
</CsScore>
</CsoundSynthesizer>
