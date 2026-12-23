<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1812-modern.csd: An Instrument that Modulates Itself
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

instr 1825                                   // feedback
  setksmps(8)                                // the signal comes back after 8 samples
  back:a = init(0)
  depth:k = line(0, p3, 1)
  sound:a = linen(oscil:a(1, p5 * (1 + depth * back), Sine), 0.07, p3, 0.075)
  outall(sound * p4)
  back = sound
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq
i 1825  0     3    0.6  400
i 1825  +     .    .    75
i 1825  +     .    .    135
</CsScore>
</CsoundSynthesizer>
