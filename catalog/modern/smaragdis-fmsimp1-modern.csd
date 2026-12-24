<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-fmsimp1-modern.csd: Simple FM: Bell and Wood
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 5, 1, 1000, .01)
Tab3@global:i = ftgen(3, 0, 1024, 8, .8, 50, 1, 100, .7, 824, 0)
Tab4@global:i = ftgen(4, 0, 512, 7, 1, 100, 0)
Tab5@global:i = ftgen(5, 0, 1024, 7, 0, 100, 1, 124, .7, 600, .7, 100, 0)
Tab6@global:i = ftgen(6, 0, 1024, 7, 0, 100, 1, 824, 1, 100, 0)

instr 1

  note:i = cpspch(p4)
  ifc:i = p5
  ifm:i = p6
  id:i = p7 * ifm  // p7 = Imax
  amp:i = p8

  km:k = oscil:k(id, 1 / p3, p9)
  kc:k = oscil:k(amp, 1 / p3, p10)

  am:a = oscil:a(km, ifm, 1)
  ac:a = oscil:a(kc, (ifc + am), 1)

  outall ac
endin
</CsInstruments>
<CsScore>
// NOTE FC  FM  I AMP
// BELL TONE
i 1 0 15 8.00 200 280 10 .854 2 2

// WOOD DRUM
i 1 11 .2 8.00 80  55    25 . 3 4
i 1 12 .2 8.00 200 137.5 25 . 3 4

// BRASSLIKE
i 1 13 .6 8.00 440 440 5 . 5 5

// CLARINET
i 1 14 .5 8.00 900 800 2 . 6 6
i 1 15 .5 8.00 900 800 3 . . .
i 1 16 .5 8.00 900 800 4 . . .
e
</CsScore>
</CsoundSynthesizer>
