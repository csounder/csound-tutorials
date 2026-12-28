<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-fm-modern.csd: the Ratio Walks to 1.618
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci FM: the Ratio Walks to 1.618
// made for this library by Dr.B & Dr.C, December 2026
// 1:1, 2:1, 3:2, 5:3, 8:5, 13:8, 21:13. Each fraction of two neighbors is closer to the golden number.
// The first ones are harmonic, and the last ones are a bell that never repeats.

giA@global:i = ftgen(0, 0, 16, -2, 1, 2, 3, 5, 8, 13, 21, 1.618034)
giB@global:i = ftgen(0, 0, 16, -2, 1, 1, 2, 3, 5, 8, 13, 1)

instr 1
  cps:i = p4      // Pitch
  amp:i = p5      // Loudness
  step:k init 3   // The fraction: 0 is 1:1, 1 is 2:1, 3 is 5:3, 7 is the golden number, 0 to 7
  indx:k init 3   // Brightness, 0 to 12
  dec:k init 1.2  // How long it stays bright, .1 to 6
  sec:k init 0.5  // A second modulator on top, 0 to 2
  ratio:k = table(int(step), giA) / table(int(step), giB)
  ratio = port(ratio, 0.04, i(ratio))
  kenv:k = expsegr:k(1, 6, 0.03, 1, 0.01)
  bri:k = pow(kenv, 2 / dec)
  mod2:a = poscil:a(sec * bri * cps * ratio * ratio, cps * ratio * ratio)
  mod:a = poscil:a(indx * bri * cps * ratio, cps * ratio + mod2)
  aL:a = poscil:a(1, cps + mod)
  aR:a = poscil:a(1, cps * 1.002 + mod)
  aenv:a = linsegr:a(0, 0.004, 1, 4, 0.4, 0.5, 0)
  outs aL * aenv * amp * 0.4, aR * aenv * amp * 0.4
endin
</CsInstruments>
<CsScore>
i 1 0   1.6 146.83 .8
i 1 1.5 1.6 220    .7
i 1 3   1.6 293.66 .7
i 1 4.5 3.5 110    .9
i 1 4.5 3.5 349.23 .5
i 1 8   4   73.42  .9
i 1 8   4   440    .4
e
</CsScore>
</CsoundSynthesizer>
