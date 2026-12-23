<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 208a-modern.csd: The Same Instrument as It Was Printed
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // sine
Cosine@global:i = ftgen(2, 0, 8192, 9, 1, 1, 90)  // cosine: a sine that starts at 90 degrees
Bessel@global:i = ftgen(37, 0, 1024, -12, 40)  // log of a modified Bessel function, 0 to 40

instr 208
  amp:i = p4
  carFreq:i = p5
  modFreq:i = p6
  index1:i = p7
  index2:i = p8
  r1:i = p9                            // partial strength: over 1 favors high partials
  r2:i = p10

  env:a = expseg(0.0000003, p3 * 0.1, amp, p3 * 0.8, amp * 0.75, p3 * 0.1, 0.0000003)
  index:a = line(index1, p3, index2)
  r:a = linseg(1, 0.1, r1, p3 - 0.2, r2, 0.1, 1)

  fmod:a = poscil(index * (r + 1 / r) / 2, modFreq, Sine)
  depth:a = index * (r - 1 / r) / 2
  amod:a = poscil(depth, index * modFreq, Cosine)
  strength:a = exp(tablei:a(depth, Bessel) + amod) * env

  car:a = poscil(strength, carFreq + fmod, Sine)
  outall(balance(car, env))
endin
</CsInstruments>
<CsScore>
// four settings
//ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     2    0.09   800   800  1     6     .1  2
i 208  +     .    .      1900  147  8     1     4   .2
i 208  .     .    .      1100  380  2     9     .5  2
i 208  .     10   .      100   100  11    3     .2  5
s
// eight notes between two settings
//ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     1    0.09   200   100  1     6     .1  2
i 208  +     .    <      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     10   0.15   800   800  9     1     .9  6
s
// six at once
//ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     11   0.09   50    51   1     6     .1  2
i 208  1     9    0.024  700   401  1     6     .1  2
i 208  2     8    .      900   147  8     1     4   .2
i 208  3     7    .      1100  381  2     9     .5  2
i 208  4     6    .      200   102  11    3     .2  5
i 208  5     6    .      800   803  9     1     .9  6
</CsScore>
</CsoundSynthesizer>
