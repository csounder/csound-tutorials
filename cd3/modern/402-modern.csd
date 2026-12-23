<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 402-modern.csd: Four Oscillators over Eight Octaves
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 402
  num:i = p4                                          // the key from the score, or...
  vel:i = p5
  midinoteonkey num, vel                              // ...from a MIDI keyboard
  freq:i = cpsmidinn(num)
  amp:i = vel / 128 * 0.15
  wheel:k = linseg:k(p6, p3 * 0.5, p7, p3 * 0.5, p8)  // the modulation wheel, from 0 to 1
  midicontrolchange 1, wheel, 0, 1
  koct:i = 16                                         // four octaves transposition factor
  fratio:k = 1 / koct - 1 + wheel * (koct - 1 / koct) // from -4 up to +4 octaves
  freq2:k = freq * (1 + fratio / 3)                   // TRANSPOSED BY 1/3 OF kfratio
  freq3:k = freq * (1 + fratio * 2 / 3)               // TRANSPOSED BY 2/3 OF kfratio
  freq4:k = freq * (1 + fratio)                       // TRANSPOSED BY kfratio
  a1:a = oscili:a(amp, freq, 1)
  a2:a = oscili:a(amp, freq2, 1)
  a3:a = oscili:a(amp, freq3, 1)
  a4:a = oscili:a(amp, freq4, 1)
  env:k = linseg:k(0, 0.02, 1, p3 - 0.12, 1, 0.1, 0)
  outall (a1 + a2 + a3 + a4) * env
endin
</CsInstruments>
<CsScore>
// THE WHOLE RANGE OF THE WHEEL
//ins  strt  dur  key  vel  wheel1  wheel2  wheel3
i 402  0     10   48   110  0       .5      1

// THE FIRST TENTH OF THE WHEEL HAS ALL THE FINE CONTROL
//ins  strt  dur  key  vel  wheel1  wheel2  wheel3
i 402  10.5  6    48   110  .0588   .11     .0588
</CsScore>
</CsoundSynthesizer>
