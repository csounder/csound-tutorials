<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4302-modern.csd: Any Text in 26 Microtones
// Sal Sofia. From The Csound Book, CD-ROM chapter 43. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 1024, 9, 1, 1, 0, 1, 1, .05)  // SINE
Trumpet@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .5, 85.33, 0)  // ADSR TRUMPET ENVELOPE
Bell@global:i    = ftgen(5, 0, 513, 5, 1, 12, 1024, 500, 1)  // EXPONENTIAL DECAY, FOR BELLS AND PLUCKS

instr 1                                 // reads a text: every letter is a pitch
  // p4 the text, p5 the lowest a in HZ, p6 seconds for each letter
  Stext:S = strget(p4)
  len:i = strlen(Stext)
  pos:i = 0
  time:i = 0
  while pos < len do
  char:i = strchar(Stext, pos)
  char = (char >= 97 ? char - 32 : char) // small letters are capitals
  if char >= 65 && char <= 90 then
  step:i = char - 65                    // A = 0, B = 1 ... Z = 25
  freq:i = p5 * 2^(step / 26)           // 26 equal steps in the octave
  event_i "i", 2, time, p6 * 1.6, 0.25, freq, freq / 2, 0, 2, 5, 2
  time = time + p6
  else
  time = time + p6 * 0.7                // a space or a comma is a short rest
  endif
  pos = pos + 1
  od
endin

instr 2                                 // single carrier FM
  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // deviation for index 1
  i3:i = (p8 - p7) * p6                 // deviation for index 2
  mpcar:a = oscil:a(p4, i1, p9)         // amplitude envelope of the carrier
  mpmod:a = oscil:a(i3, i1, p10)        // amplitude envelope of the modulator
  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator
  ttack:a = linen:a(1, 0.005, p3, 0.02)
  outall sig * ttack
endin
</CsInstruments>
<CsScore>
// THE FIRST WORDS OF THE PIECE
//ins  strt  dur  text                                         low  sec
i 1    0     .1   "Exaudi orationem meam, Domine"              440  .22

// THE THIRD MOVEMENT
//ins  strt  dur  text                                         low  sec
i 1    8.5   .1   "Alleluia. Laudate Dominum in sanctis eius"  440  .18

// CHANGE THE TEXT AND PLAY YOUR OWN
//ins  strt  dur  text                                         low  sec
i 1    18    .1   "The Csound Book"                            220  .3
</CsScore>
</CsoundSynthesizer>
