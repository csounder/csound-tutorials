<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2901-modern.csd: Pulse Wave with Modulatable Pulse-Width
// Michael A. Pocino. From The Csound Book, chapter 29. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Comparator@global:i = ftgen(1, 0, 32, 7, -1, 16, -1, 0, 1, 16, 1)  // comparator
Saw@global:i        = ftgen(2, 0, 256, 7, -1, 256, 1)  // sawtooth waveform
Sine@global:i       = ftgen(3, 0, 1024, 10, 1)  // sine wave for the LFO

opcode compare(x:a, ref:a):(a)                 // the comparator: 1 when x is above ref, -1 when it is below
  xout(table:a(x - ref, Comparator, 1, 0.5))
endop

instr 2901                                   // pulse wave with modulatable pulse-width
  width:a = oscili(0.2, p6, Sine) + 0.25
  pulse:a = compare(oscili(1, p5, Saw), width)
  env:k = linseg(0, p3 * 0.2, 1, p3 * 0.1, 0.8, p3 * 0.5, 0.8, p3 * 0.2, 0)
  outall(p4 * pulse * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   freq  lfo
i 2901  0     6    0.18  110   .5
i 2901  0     6    0.18  165   .5
i 2901  1     5    0.18  55    1
i 2901  1     5    0.12  440   1
i 2901  1     5    0.12  220   1
i 2901  1     5    0.12  660   1
i 2901  1     5    0.12  330   1
i 2901  5     6    0.18  87    3
i 2901  5     6    0.18  131   3
i 2901  5     6    0.18  44    3
i 2901  5     6    0.12  349   3
i 2901  5     6    0.12  523   3
i 2901  5     3    0.12  262   3
i 2901  8     3    0.18  294   6
i 2901  10    3    0.12  330   6
i 2901  10    6    0.18  110   2
i 2901  10    6    0.15  165   2
i 2901  10    6    0.12  55    2
i 2901  10    6    0.09  440   2
i 2901  10    6    0.09  220   2
i 2901  10    6    0.09  660   2
</CsScore>
</CsoundSynthesizer>
