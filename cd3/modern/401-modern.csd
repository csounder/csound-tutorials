<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 401-modern.csd: A Wheel That Transposes the Second Oscillator
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 401
  num:i = p4                              // the key from the score, or...
  vel:i = p5
  midinoteonkey num, vel                  // ...from a MIDI keyboard
  freq:i = cpsmidinn(num)
  amp:i = vel / 128 * 0.3
  wheel:k = linseg:k(p6, p3, p7)          // the modulation wheel, from 0 to 1
  midicontrolchange 1, wheel, 0, 1
  koct:i = 4                              // two octaves transposition factor
  fratio:k = 1 + wheel * (koct - 1)       // from no transposition up to two octaves
  a1:a = oscili:a(amp, freq, 1)
  a2:a = oscili:a(amp, freq * fratio, 1)  // THE 2ND OSCILLATOR IS TRANSPOSED BY kfratio
  env:k = linseg:k(0, 0.02, 1, p3 - 0.12, 1, 0.1, 0)
  outall (a1 + a2) * env
endin
</CsInstruments>
<CsScore>
// THE WHEEL MOVES UP
//ins  strt  dur  key  vel  wheel1  wheel2
i 401  0     6    48   100  0       1

// THE WHEEL REMAINS AT A FIFTH, AND AT AN OCTAVE
//ins  strt  dur  key  vel  wheel1  wheel2
i 401  6.5   2    48   100  .1667   .1667
i 401  9     2    55   100  .3333   .3333
</CsScore>
</CsoundSynthesizer>
