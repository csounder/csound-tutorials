<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bubblesine-modern.csd: Bubbles from Noise in the Phase
// Damián Keller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 513, 21, 1, 1)  // WHITE NOISE

// orchestra
// BubbleSine.orc
// Damian Keller. June 1997.
// White noise controls phase through sine table. Bubble-like sound.

instr 1
  amp:k = p4                   // amplitude
  freq:k = p5                  // time period: rate.
  rise:k = 0.02                // frequency range.

  damp:k = linseg:k(1, p3, 0)

  // index.
  index:a = phasor:a(freq * damp)
  index1:a = index * ftlen(2)

  // control.
  a1:a = tablei:a(index1, 2)   // f 2 is a white noise table.
  a2:a = a1 * (amp * rise)

  // sound.
  a3:a = oscili:a(amp, a2, 1)  // a2: phase through sine function.

  outall a3 / 32768
endin
</CsInstruments>
<CsScore>
// score
// BubbleSine.sco

i 1 0 5 30000 .5
</CsScore>
</CsoundSynthesizer>
