<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-arnotfm-modern.csd: Three FM Tones
// John M. Arnott II. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 1, 512, .001, 1, .001)
Tab3@global:i = ftgen(3, 0, 512, 6, .8, 64, 1, 64, 1, 128, .5, 128, .2, 32, .13, 32, .1, 32, .05, 32, 0)
Tab4@global:i = ftgen(4, 0, 512, 7, 1, 120, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 100, 1, 100, .7, 220, .7, 98, 0)

// basic chowning FM instrument
// john m. arnott II
// 2/16/90

// p3=duration   p4=fundamental  p5=amplitude p6=fn#1    p7=peakIndex
// p8=fn#2       p9=carrierfact p10=modfactor

instr 1

  ifc:i = p4 * p9
  ifm:i = p4 * p10
  index:k = oscil1i(0, p7, p3, p8)
  gate:k = oscil1i(0, p5, p3, p6)
  modsig:a = oscili:a(index * ifm, ifm, 1)
  sig:a = oscili:a(gate, ifc + modsig, 1)
  outall sig / 11703
endin
</CsInstruments>
<CsScore>
// JOHN M. ARNOTT II
// Fm tones using a simple fm orchestra and specific fcards.
// 1 BEAT/SECOND

t00 60

// SINE
// EXPONENTIAL DECAY
// ENVELOPE F1 FOR PART C
// ENVELOPE F2 FOR PART C
// ENVELOPE FOR PART D

// FM
// P1      p2      p3      p4      p5      p6      p7      p8     p9      p10
// BELL
i 1 0 8 263 10000 2 10 2 5 7
// WOOD DRUM
i 1 8 0.2 . . 3 25 4 1.45 1
// BRASS
i 1 10 0.6 . . 5 5 5 1 1
e
</CsScore>
</CsoundSynthesizer>
