<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-shift-by-hand-modern.csd: A Frequency Shifter in Nine Lines
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode freqShift(ain:a, freq:k):a

  // Phase quadrature output derived from input signal.
  areal:a, aimag:a hilbert ain

  // Sine table for quadrature oscillator.
  SineTable:i = ftgen(0, 0, 16384, 10, 1)

  // Quadrature oscillator.
  asin:a = oscili:a(1, freq, SineTable)
  acos:a = oscili:a(1, freq, SineTable, 0.25)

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

  // asig1, asig2 ins
  sig:a = soundin("808loopMono.wav")
  sig2:a = soundin("808loopMono.wav")
  kpitch:k = line:k(-100, p3, 600)
  aout:a = freqShift(sig, kpitch)

  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
