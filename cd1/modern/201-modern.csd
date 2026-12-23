<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 201-modern.csd: A Tuning Table for the Mbira
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Mbira@global:i = ftgen(1, 0, 16, -2, 269, 287, 291, 313, 336, 353, 380, 392, 431, 448, 469, 504)  // the central octave of the mbira of John Kunaka, in Hz

instr 201                             // tuning from a table of frequencies
  oct:i = int(p5)                     // the octave part of the pitch
  pchclass:i = 100 * frac(p5)         // the pitch class number (0-11)
  pch:i = table:i(pchclass + 0.5, 1)  // any fraction left will be truncated
  octfact:i = pow:i(2, oct - 8)       // the 8th octave is in the table
  freq:i = pch * octfact              // each octave is a power of two
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// A SAMPLE ARPEGGIO
//ins  strt  dur    amp  pch
i 201  0     0.75   .4   8.00
i 201  0.5   0.75   .4   8.03
i 201  1     0.75   .4   8.07
i 201  1.5   0.75   .4   9.00

// THE SEVEN PITCHES OF THE MBIRA
//ins  strt  dur    amp  pch
i 201  2.5   0.525  .4   8.00
i 201  2.85  0.525  .4   8.02
i 201  3.2   0.525  .4   8.03
i 201  3.55  0.525  .4   8.05
i 201  3.9   0.525  .4   8.07
i 201  4.25  0.525  .4   8.08
i 201  4.6   0.525  .4   8.10
i 201  4.95  0.525  .4   9.00
</CsScore>
</CsoundSynthesizer>
