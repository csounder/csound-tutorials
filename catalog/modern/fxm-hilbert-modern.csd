<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hilbert-modern.csd: Move Every Frequency by the Same Step
// Sean Costello. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  dur:i = p3
  // Initial amount of frequency shift.
  // It can be positive or negative.
  begshift:i = p4
  // Final amount of frequency shift.
  // It can be positive or negative.
  endshift:i = p5

  // A simple envelope for determining the
  // amount of frequency shift.
  freq:k = linseg:k(begshift, dur, endshift)

  // Use the sound of your choice.
  ain:a = soundin("mary.wav")

  // Phase quadrature output derived from input signal.
  areal:a, aimag:a hilbert ain

  // Quadrature oscillator.
  asin:a = oscili:a(1, freq, 1)
  acos:a = oscili:a(1, freq, 1, 0.25)

  // Use a trigonometric identity.
  // See the references for further details.
  mod1:a = areal * acos
  mod2:a = aimag * asin

  // Both sum and difference frequencies can be
  // output at once.
  // aupshift corresponds to the sum frequencies.
  upshift:a = (mod1 - mod2) * 0.7
  // adownshift corresponds to the difference frequencies.
  downshift:a = (mod1 + mod2) * 0.7

  // Notice that the adding of the two together is
  // identical to the output of ring modulation.

  outall (upshift + downshift) * 2.1
endin
</CsInstruments>
<CsScore>
// Sine table for quadrature oscillator.

// Starting with no shift, ending with all
// frequencies shifted up by 200 Hz.
i 1 0 2 0 200

// Starting with no shift, ending with all
// frequencies shifted down by 200 Hz.
i 1 2 2 0 -200
e
</CsScore>
</CsoundSynthesizer>
