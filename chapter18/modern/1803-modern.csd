<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1803-modern.csd: Two Control Instruments: Portamento and Vibrato
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

freq@global:k = init(0)
vibrato@global:k = init(0)

instr 1804                                   // slides from the last note to this one
  freq = linseg(p5, p3 * 0.1, p6, p3 * 0.9, p6)
endin

instr 1805                                   // the vibrato
  vibrato = oscil(p4, p5, Sine)
endin

instr 1806                                   // follows both of them
  outall(oscil:a(linen:k(p4, 0.01, p3, 0.01), freq * (1 + vibrato), Sine))
endin
</CsInstruments>
<CsScore>
// FREQUENCY
//ins   strt  dur  unused  last  next
i 1804  0     0.4  0       440   440
i 1804  +     .    .       pp6   660
i 1804  +     .    .       pp6   550

// VIBRATO
//ins   strt  dur  depth  rate
i 1805  0     1.2  0.14   4.5

// OSCILLATOR
//ins   strt  dur  amp
i 1806  0     1.2  0.3
</CsScore>
</CsoundSynthesizer>
