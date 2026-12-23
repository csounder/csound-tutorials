<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// kung-xanadu-modern.csd: Xanadu (Short Version)
// Joseph T. Kung. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave
Tab2@global:i = ftgen(2, 0, 8192, 11, 1)  // cosine wave
Tab3@global:i = ftgen(3, 0, 8192, -12, 20.0)  // unscaled ln(I(x)) from 0 to 20.0

// instrument 1 : plucked strings chorused left/right and
// pitch-shifted and delayed taps thru exponential
// functions, and delayed.

instr 1
  shift:i = 0.00666667                   // shift it 8/1200.
  pch:i = cpspch(p5)                     // convert parameter 5 to cps.
  oct:i = octpch(p5)                     // convert parameter 5 to oct.
  vib:k = oscil:k(1 / 120, pch / 50, 1)  // vibrato
  ag:a = pluck(0.061, cpsoct(oct + vib), 1000, 1, 1)
  gleft:a = pluck(0.061, cpsoct(oct + shift), 1000, 1, 1)
  gright:a = pluck(0.061, cpsoct(oct - shift), 1000, 1, 1)
  kf1:k = expon:k(0.1, p3, 1.0)          // exponential from 0.1 to 1.0
  kf2:k = expon:k(1.0, p3, 0.1)          // exponential from 1.0 to 0.1
  dump:a delayr 2.0                      // set delay line of 2.0 sec

  tap1:a = deltapi(kf1)                  // tap delay line with kf1 func.
  tap2:a = deltapi(kf2)                  // tap delay line with kf2 func.

  ad1:a = deltap(2.0)                    // delay 2 sec.
  ad2:a = deltap(1.1)                    // delay 1.1 sec.
  delayw ag                              // put ag signal into delay line.
  outs gleft + tap1 + ad1, gright + tap2 + ad2
endin

// instrument 2 : plucked strings chorused left/right and
// pitch-shifted with fixed delayed taps.

instr 2
  shift:i = 0.00666667                   // shift it 8/1200.
  pch:i = cpspch(p5)                     // convert parameter 5 to cps.
  oct:i = octpch(p5)                     // convert parameter 5 to oct.
  vib:k = oscil:k(1 / 120, pch / 50, 1)  // vibrato
  ag:a = pluck(0.0305, cpsoct(oct + vib), 1000, 1, 1)
  gleft:a = pluck(0.0305, cpsoct(oct + shift), 1000, 1, 1)
  gright:a = pluck(0.0305, cpsoct(oct - shift), 1000, 1, 1)
  dump:a delayr 0.3                      // set delay line of 0.3 sec

  ad1:a = deltap(0.1)                    // delay 100 msec.
  ad2:a = deltap(0.2)                    // delay 200 msec.
  delayw ag                              // put ag sign into del line.
  outs gleft + ad1, gright + ad2
endin

// instrument 3 : new FM algorithm, modified to produce large timbre
// shifts using modulation of i and r. detuned chorusing employed.
instr 3
  shift:i = 0.00666667                   // shift it 8/1200.
  pch:i = cpspch(p5)                     // convert parameter 5 to cps.
  oct:i = octpch(p5)                     // convert parameter 5 to oct.
  kadsr:k = linseg:k(0, p3 / 3, 1.0, p3 / 3, 1.0, p3 / 3, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 3, 5, p3 / 3, 3, p3 / 3, 0) // ADSR envelope for I
  modr:k = linseg:k(p6, p3, p7)          // r moves from p6->p7 in p3 sec.
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)             // a1*2 is normalized from 0-1.
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)           // lookup tbl in f3, normal index
  ao1:a = oscil:a(a1, pch, 2)            // cosine
  a4:a = exp(-0.5 * a3 + ao1)
  ao2:a = oscil:a(a2 * pch, pch, 2)      // cosine
  outl:a = oscil:a(0.0305 * kadsr * a4, ao2 + cpsoct(oct + shift), 1) // fnl outleft
  outr:a = oscil:a(0.0305 * kadsr * a4, ao2 + cpsoct(oct - shift), 1) // fnl outright
  outs outl, outr
endin
</CsInstruments>
<CsScore>
// Score for final project in digital audio processing

// Piece entitled : X A N A D U (short version)
// Joseph T. Kung, 12/12/88

// The first part of the score will specify all function
// Tables used in the piece. the second part specifies
// The instruments and notes. the latter is divided into
// 7 sections, each playing a chord on a different
// INSTRUMENT.
// The chords are uncommon guitar chords that use the open
// B and e strings often. these will be transposed by
// OCTAVES ON SOME CHORDS.

// Each instrument will play a chord for 15 seconds. the
// TIMBRE
// Of the instrument will change in that interval and join
// With the next instrument/chord sequence. instrument 3
// Uses a modified fm synthesis technique. this is joined
// By an additional plucked-string instrument
// (INSTRUMENTS 1 AND 2).

// The Function Tables
// All functions are post-normalized (max value is 1) if p4 is
// POSITIVE.

// This section comprises all the new fm sounds

// F#7addB chord on a guitar
i 3 0 15 0 7.06 2.0 0.2  // F#
i 3 . .  . 8.01 .   .  // C# above
i 3 . .  . 8.06 .   .  // F# octave above 1st one
i 3 . .  . 8.10 .   .  // Bb next one up
i 3 . .  . 8.11 .   .  // B
i 3 . .  . 9.04 .   .  // E

// D6add9 chord on a guitar
i 3 7.5 15 0 6.02 1.7 0.5  // D
i 3 .   .  . 6.09 .   .  // A above
i 3 .   .  . 7.02 .   .  // D octave above 1st one
i 3 .   .  . 7.06 .   .  // F# next one up
i 3 .   .  . 6.11 .   .  // B
i 3 .   .  . 7.04 .   .  // E

// Bmajadd11 chord on a guitar
i 3 15 15 0 7.11 1.4 0.8  // B
i 3 .  .  . 8.06 .   .  // F# above
i 3 .  .  . 8.11 .   .  // B octave above 1st one
i 3 .  .  . 9.03 .   .  // D# next one up
i 3 .  .  . 8.11 .   .  // B
i 3 .  .  . 9.04 .   .  // E

// Amajadd9 chord on a guitar
i 3 22.5 15 0 6.09 1.1 1.1  // A
i 3 .    .  . 7.04 .   .  // E above
i 3 .    .  . 8.09 .   .  // A octave above 1st one
i 3 .    .  . 8.01 .   .  // C# next one up
i 3 .    .  . 7.11 .   .  // B
i 3 .    .  . 8.04 .   .  // E

// Bmajadd11 chord on a guitar
i 3 30 15 0 6.11 0.8 1.4  // B
i 3 .  .  . 7.06 .   .  // F# above
i 3 .  .  . 7.11 .   .  // B octave above 1st one
i 3 .  .  . 8.03 .   .  // D# next one up
i 3 .  .  . 7.11 .   .  // B
i 3 .  .  . 8.04 .   .  // E

// Gmaj6 chord on a guitar
i 3 37.5 15 0 5.07 0.5 1.7  // G
i 3 .    .  . 6.02 .   .  // D above
i 3 .    .  . 6.07 .   .  // G octave above 1st one
i 3 .    .  . 6.11 .   .  // B on G string
i 3 .    .  . 6.11 .   .  // B
i 3 .    .  . 7.04 .   .  // E

// F#7addB chord on a guitar
i 3 45 15 0 7.06 0.2 2.0  // F#
i 3 .  .  . 8.01 .   .  // C# above
i 3 .  .  . 8.06 .   .  // F# octave above 1st one
i 3 .  .  . 8.10 .   .  // Bb next one up
i 3 .  .  . 8.11 .   .  // B
i 3 .  .  . 9.04 .   .  // E

// This section adds the plucked chords to the beginning of each
// SECTION.

//F#7addB chord on a guitar
i 1       0     10 0 8.06  // F#
i 1       0.1   .  . 9.01  // C# above
i 1       0.2   .  . 9.06  // F# octave above 1st one
i 1       0.3   .  . 9.10  // Bb next one up
i 1       0.4   .  . 9.11  // B
i 1       0.5   .  . 10.04  // E

//D6add9 chord on a guitar
i 2      7.5   10 0 8.02  // D
i 2      7.6   .  . 8.09  // A above
i 2      7.7   .  . 9.02  // D octave above 1st one
i 2      7.8   .  . 9.06  // F# next one up
i 2      7.9   .  . 9.11  // B
i 2      8.0   .  . 10.04  // E

//Bmajadd11 chord on a guitar
i 2         15    10 0 8.11  // B
i 2         15.1  .  . 9.06  // F# above
i 2         15.2  .  . 9.11  // B octave above 1st one
i 2         15.3  .  . 10.03  // D# next one up
i 2         15.4  .  . 9.11  // B
i 2         15.5  .  . 10.04  // E

//Amajadd9 chord on a guitar
i 2        22.5  10 0 8.09  // A
i 2        22.6  .  . 9.04  // E above
i 2        22.7  .  . 10.09  // A octave above 1st one
i 2        22.8  .  . 10.01  // C# next one up
i 2        22.9  .  . 9.11  // B
i 2        23.0  .  . 10.04  // E

//Bmajadd11 chord on a guitar
i 2         30    10 0 8.11  // B
i 2         30.1  .  . 9.06  // F# above
i 2         30.2  .  . 9.11  // B octave above 1st one
i 2         30.3  .  . 10.03  // D# next one up
i 2         30.4  .  . 9.11  // B
i 2         30.5  .  . 10.04  // E

//Gmaj6 chord on a guitar
i 2     37.5  10 0 8.07  // G
i 2     37.6  .  . 9.02  // D above
i 2     37.7  .  . 9.07  // G octave above 1st one
i 2     37.8  .  . 9.11  // B on G string
i 2     37.9  .  . 9.11  // B
i 2     38.0  .  . 10.04  // E

//F#7addB chord on a guitar
i 1       45    10 0 9.06  // F#
i 1       45.1  .  . 10.01  // C# above
i 1       45.2  .  . 10.06  // F# octave above 1st one
i 1       45.3  .  . 10.10  // Bb next one up
i 1       45.4  .  . 10.11  // B
i 1       45.5  .  . 11.04  // E
e
</CsScore>
</CsoundSynthesizer>
