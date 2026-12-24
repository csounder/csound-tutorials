<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-hilbert-barberpole-modern.csd: Barber-Pole Phasing
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.
// kr must equal sr for the barberpole effect to work.

// Instrument #1
instr 1
  dur:i = p3
  begshift:i = p4
  endshift:i = p5

  // sawtooth wave, not bandlimited
  saw:a = phasor:a(100)
  // add offset to center phasor amplitude between -.5 and .5
  saw = saw - 0.5
  // sawtooth wave, with amplitude of 10000
  ain:a = saw * 0.61

  // The envelope of the frequency shift.
  freq:k = linseg:k(begshift, dur, endshift)

  // Phase quadrature output derived from input signal.
  areal:a, aimag:a hilbert ain

  // The quadrature oscillator.
  asin:a = oscili:a(1, freq, 1)
  acos:a = oscili:a(1, freq, 1, 0.25)

  // Based on trignometric identities.
  mod1:a = areal * acos
  mod2:a = aimag * asin

  // Calculate the up-shift and down-shift.
  upshift:a = (mod1 + mod2) * 0.7
  downshift:a = (mod1 - mod2) * 0.7

  // Mix in the original signal to achieve the barberpole effect.
  mix1:a = upshift + ain
  mix2:a = upshift + ain

  // Make sure the output doesn't get louder than the original signal.
  out1:a = balance(mix1, ain)
  out2:a = balance(mix2, ain)

  outs out1, out2
endin
</CsInstruments>
<CsScore>
// Table 1: A sine wave for the quadrature oscillator.

// The score.
// p4 = frequency shifter, starting frequency.
// p5 = frequency shifter, ending frequency.
i 1 0 6 -10 10
e
</CsScore>
</CsoundSynthesizer>
