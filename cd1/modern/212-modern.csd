<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 212-modern.csd: Just Intonation with a Movable Tonic
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Just@global:i = ftgen(1, 0, 16, -2, 1.000000, 1.066667, 1.125000, 1.200000, 1.250000, 1.333333, 1.406250, 1.500000, 1.600000, 1.666667, 1.777778, 1.875000)  // a 5-limit just scale

gref@global:i = 0            // initialize the pitch reference to c
gbase@global:i = cpspch(4.00)

instr 212
  note:i = p5                // the note number from the score...
  vel:i = p4 * 127
  midinoteonkey note, vel    // ...or from a MIDI keyboard
  oct:i = int(note / 12)     // the octave number
  note = note % 12           // the note number (0-11)
  amp:i = p4
  if oct > 3 igoto play      // the lowest keys make no sound
  gref = note                // they set the new tonic
  fact:i = table:i(gref, 1)
  gbase = cpspch(4.00) * fact
  amp = 0                    // and this note is silent
play:
  lookup:i = note - gref     // offset the lookup point by the tonic
  if lookup >= 0 igoto nomod // if the offset goes below zero
  lookup = lookup + 12       // add 12
  oct = oct - 1              // and go down an octave
nomod:
  fact = table:i(lookup, 1)  // look up the just factor
  octfact:i = pow:i(2, oct - 1) // octave multiplication factor
  freq:i = octfact * gbase * fact
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(amp * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// TONIC C, AND A C MAJOR CHORD
//ins  strt  dur  amp  note
i 212  0     .1   .2   36
i 212  0     2    .2   60
i 212  0     2    .2   64
i 212  0     2    .2   67

// TONIC D, D MAJOR
//ins  strt  dur  amp  note
i 212  2     .1   .2   38
i 212  2     2    .2   62
i 212  2     2    .2   66
i 212  2     2    .2   69

// TONIC G, G MAJOR
//ins  strt  dur  amp  note
i 212  4     .1   .2   43
i 212  4     2    .2   59
i 212  4     2    .2   62
i 212  4     2    .2   67

// TONIC C AGAIN
//ins  strt  dur  amp  note
i 212  6     .1   .2   36
i 212  6     3    .2   60
i 212  6     3    .2   64
i 212  6     3    .2   67
</CsScore>
</CsoundSynthesizer>
