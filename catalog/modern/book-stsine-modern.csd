<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-stsine-modern.csd: Compress, Expand, Limit
// Marc Resibois. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0)  // BASIC SINE WAVE TABLE

// static sine compressed/expanded/limited
// threshold = 15000
// p4 = oscillator amplitude
// p5 = upper gain
// p6 = lower gain

instr 1
  ig1:i = p5
  ig2:i = p6
  sp1:i = 1
  sp2:i = 1
  thresh:k init 15000

  osc:a = oscil:a(p4, 440, 1)
  aout:a = dam(osc, thresh, ig1, ig2, sp1, sp2)
  outall aout / 32768

endin
</CsInstruments>
<CsScore>
// Amplitude over the threshold - compressed

i 1 0.0 0.1 30000 0.1 1.0

// AMPLITUDE OVER THE THRESHOLD - EXPANDED

i 1 0.2 0.1 20000 2.0 1.0

// Amplitude over the threshold - unchanged

i 1 0.4 0.1 25000 1.0 1.0

// Amplitude under the threshold - compressed

i 1 0.6 0.1 10000 1.0 0.1

// Amplitude under the threshold - expanded

i 1 0.8 0.1 1000 1.0 5.0

// Amplitude under the threshold - unchanged

i 1 1.0 0.1 4000 1.0 1.0

e
</CsScore>
</CsoundSynthesizer>
