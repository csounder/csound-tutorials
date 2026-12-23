<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1806-modern.csd: Two Tones that Fuse
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8193, 10, 1)  // sine
Second@global:i = ftgen(2, 0, 2, 10, 1)  // two points only

vibrato@global:k = init(0)

instr 1813                                   // one vibrato for everyone
  rate:k = line(p5, p3, p6)                  // from p5 to p6
  vibrato = oscil(0.01, rate, Sine)
endin

instr 1814                                   // oscillator 1
  outall(oscil:a(p4, p5 * (1 + vibrato), Sine))
endin

instr 1815                                   // oscillator 2
  outall(oscil:a(p4, p5 * (1 + vibrato), Second))
endin
</CsInstruments>
<CsScore>
// THE VIBRATO
//ins   strt  dur  unused  rate1  rate2
i 1813  0     5    0       3.00   6.00

// THE TWO TONES
//ins   strt  dur  amp  freq
i 1814  0     5    0.3  240
//ins   strt  dur  amp  freq
i 1815  0     5    0.3  367
</CsScore>
</CsoundSynthesizer>
