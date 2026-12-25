<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-noisy-glide-modern.csd: An Octave with a Rough Edge
// Keith Hamel. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 16, 1, 224, 1, 16, 0, 16, -1, 224, -1, 16, 0, 512, 0)  // GEN 7 FUNCTION TABLE

instr 1

  ist:i = cpspch(p5)                    // start pitch
  end:i = cpspch(p5 + 1.00)             // end pitch
  kpitch:k = line:k(ist, p3, end)       // gliss from start to end
  env:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0) // up-down envelope
  krand:k = randi:k(kpitch * 0.03, kr)  // a band of frequencies
  index:a = phasor:a(kpitch + krand)    // read table at pitch rate
  sig:a = table:a(index * 1024, 1)      // index table
  outall sig * env                      // output signal

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .854 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
