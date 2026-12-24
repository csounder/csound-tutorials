<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hilbert-hello-modern.csd: Hello, Up and Down
// Sean Costello. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine table for quadrature oscillator

instr 1

  dur:i = p3
  begshift:i = p4                     // initial amount of frequency shift - can be positive or negative
  endshift:i = p5                     // final amount of frequency shift - can be positive or negative

  freq:k = linseg:k(begshift, dur, endshift) // A simple envelope for determining the amount of frequency shift.

  ain:a = soundin("sp_hellorcb.aif")  // Use the sound of your choice.

  areal:a, aimag:a hilbert ain        // Phase quadrature output derived from input signal.

  asin:a = oscili:a(1, freq, 1)       // Quadrature oscillator.
  acos:a = oscili:a(1, freq, 1, 0.25)

  mod1:a = areal * acos               // Trigonometric identity - see references for further details.
  mod2:a = aimag * asin

  // Both sum and difference frequencies can be output at once.
  upshift:a = (mod1 + mod2) * 0.7     // aupshift corresponds to the sum frequencies, while
  downshift:a = (mod1 - mod2) * 0.7   // adownshift corresponds to the difference frequencies.
  // Notice that the adding of the two together is identical
  outs upshift, upshift               // to the output of ring modulation.

endin
</CsInstruments>
<CsScore>
// a simple score
i 1 0 20 0 400  // starting with no shift, ending with all
// frequencies shifted up by 200 Hz.
i 1 21 20 0 -400  // starting with no shift, ending with all
// frequencies shifted up by 200 Hz.
e
</CsScore>
</CsoundSynthesizer>
