<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1805-modern.csd: Two Tones that Stay Apart
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8193, 10, 1)  // sine
Second@global:i = ftgen(2, 0, 2, 10, 1)  // two points only

instr 1811                                   // fixed-frequency oscillator 1
  outall(oscil:a(p4, p5, Sine))
endin

instr 1812                                   // fixed-frequency oscillator 2
  outall(oscil:a(p4, p5, Second))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq
i 1811  0     5    0.3  240
//ins   strt  dur  amp  freq
i 1812  0     5    0.3  367
</CsScore>
</CsoundSynthesizer>
