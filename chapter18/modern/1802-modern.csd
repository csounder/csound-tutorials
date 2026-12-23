<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1802-modern.csd: Portamento from a Control Instrument
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

freq@global:k = init(0)                      // the frequency that both instruments share

instr 1802                                   // slides from the last note to this one
  freq = linseg(p5, p3 * 0.1, p6, p3 * 0.9, p6)
endin

instr 1803                                   // one long note that follows the frequency
  outall(oscil:a(linen:k(p4, 0.01, p3, 0.01), freq, Sine))
endin
</CsInstruments>
<CsScore>
// THREE NOTES FOR THE CONTROL INSTRUMENT
//ins   strt  dur  unused  last  next
i 1802  0     0.4  0       440   440
i 1802  +     .    .       pp6   660
i 1802  +     .    .       pp6   550

// ONE LONG NOTE FOR THE OSCILLATOR
//ins   strt  dur  amp
i 1803  0     1.2  0.3
</CsScore>
</CsoundSynthesizer>
