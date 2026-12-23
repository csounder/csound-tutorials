<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1801-modern.csd: Portamento with One Instrument
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

instr 1801                                   // simple portamento
  // p5 is the frequency of the last note, and p6 of this one
  freq:k = linseg(p5, p3 * 0.1, p6, p3 * 0.9, p6)
  outall(oscil:a(p4, freq, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  last  next
i 1801  0     0.4  0.3  440   440
i 1801  +     .    .    pp6   660
i 1801  +     .    .    pp6   550
</CsScore>
</CsoundSynthesizer>
