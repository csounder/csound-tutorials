<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-pocsuboct-modern.csd: Sub-Octave for Guitar
// Michael Pocino. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2, 2, -1, 1)
Tab2@global:i = ftgen(2, 0, 32, 7, 0, 16, 0, 0, 1, 16, 1)

// a guitar sub octave generator based on typical analog designs.  best used
// with monophonic inputs, and mixed with original signal.  (direct signal
// sounds good about 2 or 3 times louder than sub octave.)

instr 1

  // might want to change these,
  // depending on desired mix
  dlev:i = 1.0                   // level of direct guitar signal
  sublev:i = 0.3                 // level of sub octave signal

  // probably don't need to change these unless something sounds wrong
  stl:i = 0.4                    // schmidtt trigger level for square wave
  incr:i = sr / 8                // used for incrementing divide by 2 counter

  ain:a = soundin("guitar.aif")  // the sound file to be processed

  // 700 Hz LPF
  lpf:a = butterlp(ain, 700)

  pwr:k = rms(lpf)

  // generate square wave with hard limiter function with an adaptive schmidtt
  // trigger to prevent too much noise from glitches

  high:a = table:a((lpf - stl * pwr) / 5000 + 16, 2)
  low:a = table:a((-lpf - stl * pwr) / 5000 + 16, 2)
  sqr1:a = samphold:a(high - low, high + low)

  // a quick and dirty differentiator to generate an edge triggered gate
  // for the divide by 2 counter

  dela:a = delay1(sqr1)
  gate:a = -sqr1 + dela

  // using a divide by 2 counter to get one octave lower (square wave)
  // adel IS LIKE USING Q' ON A D FLIP-FLOP

  aphs:a = phasor:a(abs(gate * incr))
  sub1:a = table:a(aphs, 1, 1)
  sub2:a = tone(sub1, 3000)

  // invert every other cycle of the direct signal to get sub octave
  sub:a = sub2 * ain

  aout:a = butterlp(sub, 600)

  outall (0.5 * (sublev * aout + dlev * ain)) * 2.6

endin
</CsInstruments>
<CsScore>
// play one note long enough to play sound file you want to process

i 1 0 15 0

e
</CsScore>
</CsoundSynthesizer>
