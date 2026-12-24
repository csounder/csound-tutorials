<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-btsine-modern.csd: Two Sines into a Compressor
// Marc Resibois. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0)  // BASIC SINE WAVE TABLE

// beating sine waves
// threshold = 15000
// p4 = oscillator amplitude
// p5 = upper gain
// p6 = lower gain

instr 1
  ig1:i = p5
  ig2:i = p6
  it1:i = 1
  it2:i = 1
  thresh:k init 7500

  osc1:a = oscil:a(p4 / 2, 440, 1)
  osc2:a = oscil:a(p4 / 2, 445, 1)
  osc:a = osc1 + osc2
  aout:a = dam(osc, thresh, ig1, ig2, it1, it2)
  outall aout / 32768

endin
</CsInstruments>
<CsScore>
i 1 0.0 0.4 30000 1    0.1
i 1 0.5 0.4 30000 0.01 1

e
</CsScore>
</CsoundSynthesizer>
