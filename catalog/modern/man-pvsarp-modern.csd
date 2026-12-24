<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsarp-modern.csd: Spectral Arpeggio
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

// additions by Menno Knevel 2021

instr 1

  sig:a = diskin2:a("flute.aiff", 1, 0, 1)     // get the sample in
  depth:i = p4
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)    // analyse it
  bin:k = oscili:k(0.1, 0.05, 1)               // ftable 1 in the 0-1 range
  ftps:f = pvsarp(fsig, bin + 0.01, depth, 7)  // arpeggiate it (range 220.5 - 2425.5)
  tps:a = pvsynth(ftps)                        // synthesise it
  outs tps, tps

endin

instr 2

  sig:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  depth:i = p4
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)    // analyse it
  bin:k = oscili:k(0.1, 0.3, 1)                // ftable 1 in the 0-1 range
  ftps:f = pvsarp(fsig, bin + 0.01, depth, 7)  // arpeggiate it (range 220.5 - 2425.5)
  tps:a = pvsynth(ftps)                        // synthesise it
  outs tps, tps

endin
</CsInstruments>
<CsScore>
s
i 1 0 10 0.5  // notes for the flute sample
i 1 + 10 1
s
i 2 0 10 0.9  // notes for the microphone
e
</CsScore>
</CsoundSynthesizer>
