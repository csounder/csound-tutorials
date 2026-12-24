<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-spectral-arp-modern.csd: An Arpeggio inside the Voice
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

// Initialize the global variables.

instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  depth:i = p4

  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)    // analyse it
  bin:k = oscili:k(0.1, 0.5, 1)                // ftable 1 in the 0-1 range
  ftps:f = pvsarp(fsig, bin + 0.01, depth, 2)  // arpeggiate it (range 220.5 - 2425.5)
  tps:a = pvsynth(ftps)                        // synthesise it

  outall tps
endin
</CsInstruments>
<CsScore>
i 1 0 10 0.9
i 1 + 10 0.5
e
</CsScore>
</CsoundSynthesizer>
