<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-rnd31-modern.csd: Random with Many Shapes
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // Create random numbers at a-rate in the range -2 to 2 with
  a31:a = rnd31:a(2, -0.5)    // a triangular distribution, seed from the current time.
  freq:a = a31 * 500 + 100    // Use the random numbers to choose a frequency.
  a1:a = oscili:a(0.5, freq)  // uses sine
  outs a1, a1

endin
</CsInstruments>
<CsScore>
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
