<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03a01-modern.csd: One Number, One Line
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz
instr 1
  Amp:i = p4                     // amplitude taken from the 4th parameter of the score line
  Freq:i = p5                    // frequency taken from the 5th parameter
  kPan:k = line:k(0, p3, 1)      // move from 0 to 1 in the duration of this instrument call (p3)
  Note:a = oscils(Amp, Freq, 0)  // create an audio signal
  aL:a, aR:a pan2 Note, kPan     // let the signal move from left to right
  outs aL * 4.3, aR * 4.3        // write it to the output
endin
</CsInstruments>
<CsScore>
i 1 0 3 0.2 443
</CsScore>
</CsoundSynthesizer>
