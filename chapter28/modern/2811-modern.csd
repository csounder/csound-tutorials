<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2811-modern.csd: PVREAD with Globally Controlled FM
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 16384, 10, 1)  // sine

Time@global:k = init(0)
Index@global:k = init(0)

instr 2811                                   // a global time-pointer and FM index for all notes of 2812
  Time = line(0, p3, p4)
  Index = expseg(5, p3 * 0.4, 5, p3 * 0.6, 0.001)
endin

instr 2812                                   // globally controlled FM synthesizer
  freq:k, amp:k pvread Time, "hellorcb.pvx", p4
  mod:a = oscili(freq * Index, freq, Sine)
  outall(oscili(amp, freq + mod, Sine) * p5)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2811  0     25   2.2
//ins   strt  dur  bin  gain
i 2812  0     25   8    3.7
i 2812  1     24   10   2.22
i 2812  5     20   12   1.11
i 2812  9     16   14   0.74
i 2812  13    12   18   0.74
i 2812  17    8    26   1.48
i 2812  21    4    43   3.7
</CsScore>
</CsoundSynthesizer>
