<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-routing-modern.csd: Macros and Routing
// Alex Hofmann. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, -1, 1024, 1)  // saw-waveform functiontable
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)  // sine-waveform functiontable

instr 1
  Saw:a = oscili:a(0.2, 150, 1)
  outs Saw, Saw
endin

instr 2
  Saw:a = oscili:a(0.2, 150, 1)
  Filtered:a = lowpass2(Saw, 200, 5)
  outs Filtered, Filtered
endin

instr 3
  SinLFO:k = oscili:k(50, 3, 2)
  Saw:a = oscili:a(0.2, 150 + SinLFO, 1)
  Filtered:a = lowpass2(Saw, 200, 5)
  outs Filtered, Filtered
endin

instr 4
  SinLFO:k = oscili:k(50, 3, 2)
  Saw:a = oscili:a(0.2, 150, 1)
  Filtered:a = lowpass2(Saw, 200 + SinLFO, 5)
  outs Filtered, Filtered
endin
</CsInstruments>
<CsScore>
//  instr  start  dur
i 1 0 2
i 2 3 2
i 3 6 2
i 4 9 2
e
</CsScore>
</CsoundSynthesizer>
