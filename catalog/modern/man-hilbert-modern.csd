<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-hilbert-modern.csd: Hilbert: Frequency Shifter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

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
  ain:a = diskin2:a("beats.wav", 1, 0, 1)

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

  outs upshift, upshift
endin
</CsInstruments>
<CsScore>
// Sine table for quadrature oscillator.

// Starting with no shift, ending with all
// frequencies shifted up by 2000 Hz.
i 1 0 6 0 2000

// Starting with no shift, ending with all
// frequencies shifted down by 250 Hz.
i 1 7 6 0 -250
e
</CsScore>
</CsoundSynthesizer>
