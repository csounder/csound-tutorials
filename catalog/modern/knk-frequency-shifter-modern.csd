<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-frequency-shifter-modern.csd: Frequency Shifter
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode freqShift(ain:a, freq:k):a

  // Phase quadrature output derived from input signal.
  areal:a, aimag:a hilbert ain
  // Sine table for quadrature oscillator.
  // iSineTable ftgen 0, 0, 16384, 10, 1
  // Quadrature oscillator.
  asin:a = oscili:a(1, freq)
  acos:a = oscili:a(1, freq, -1, 0.25)
  // Use a trigonometric identity.
  // See the references for further details.
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // Both sum and difference frequencies can be
  // output at once.
  // aupshift corresponds to the sum frequencies.
  upshift:a = (mod1 + mod2) * 0.7
  // adownshift corresponds to the difference frequencies.
  downshift:a = (mod1 - mod2) * 0.7
  // Notice that the adding of the two together is
  // identical to the output of ring modulation.
  xout upshift
endop

instr 1
  shift:k init 80  // Shift (Hz), -800 to 800
  ain:a = diskin2:a("sing.wav", 1, 0, 1)
  sig:a = freqShift(ain, shift)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
