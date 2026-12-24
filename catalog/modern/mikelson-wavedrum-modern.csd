<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-wavedrum-modern.csd: A Square Drum and Two Sticks
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)

// physical models 1
// coded:        1/22/97 hans mikelson

instr 8   // drum stick 1

  gdrum@global:a init 0

  // frequency
  fqc:i = cpspch(p5)

  // amp envelope
  // kampenv  linseg  0,.01,1,p3-.01,1

  // initialize the delay line with noise
  shape:a = linseg:a(0, 1 / fqc / 8, -p4 / 2, 1 / fqc / 4, p4 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  gdrum = tone(shape, p6)

endin

instr 9   // a square drum

  itube:i = p7
  fdbck1:i = p8
  fdbck2:i = p9
  width:i = p10
  length:i = p11
  diagnl:i = sqrt(width * width + length * length)

  nodea:a init 0
  nodeb:a init 0
  nodec:a init 0
  noded:a init 0
  filtr:a init 0
  blocka2:a init 0
  blocka3:a init 0
  blockb2:a init 0
  blockb3:a init 0
  blockc2:a init 0
  blockc3:a init 0
  blockd2:a init 0
  blockd3:a init 0

  // frequency
  fqc:i = cpspch(p5)
  pfilt:i = p6

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // delay lines
  lineab:a = delay(nodea + gdrum + filtr, length / fqc)
  lineba:a = delay(nodeb + gdrum + filtr, length / fqc)
  linebc:a = delay(nodeb + gdrum + filtr, width / fqc)
  linecb:a = delay(nodec + gdrum + filtr, width / fqc)
  linecd:a = delay(nodec + gdrum + filtr, length / fqc)
  linedc:a = delay(noded + gdrum + filtr, length / fqc)
  linead:a = delay(nodea + gdrum + filtr, width / fqc)
  lineda:a = delay(noded + gdrum + filtr, width / fqc)
  lineac:a = delay(nodea + gdrum + filtr, diagnl / fqc)
  lineca:a = delay(nodec + gdrum + filtr, diagnl / fqc)
  linebd:a = delay(nodeb + gdrum + filtr, diagnl / fqc)
  linedb:a = delay(noded + gdrum + filtr, diagnl / fqc)

  // filter the delayed signal and feedback into the delay.
  // implements DC blocking.
  blocka1:a = -(lineba + lineca + lineda) / fdbck1
  blocka2 = blocka1 - blocka3 + 0.99 * blocka2
  blocka3 = blocka1
  nodea = blocka2

  // node b
  blockb1:a = -(lineba + lineca + lineda) / fdbck1
  blockb2 = blockb1 - blockb3 + 0.99 * blockb2
  blockb3 = blockb1
  nodeb = blockb2

  // node c
  blockc1:a = -(lineba + lineca + lineda) / fdbck1
  blockc2 = blockc1 - blockc3 + 0.99 * blockc2
  blockc3 = blockc1
  nodec = blockc2

  // node d
  blockd1:a = -(lineba + lineca + lineda) / fdbck1
  blockd2 = blockd1 - blockd3 + 0.99 * blockd2
  blockd3 = blockd1
  noded = blockd2

  // body resonance
  atube:a = delay(nodea, itube / fqc)
  filtr = tone(atube, 1000)
  filtr = filtr / fdbck2

  // scale and output
  outall nodea * ampenv * 0.0305

endin

instr 10  // drum stick 2

  gdrum init 0

  // frequency
  fqc:i = cpspch(p5)

  // amp envelope
  // kampenv linseg  0,.01,1,p3-.01,1

  // initialize the delay line with noise
  kshape:k = linseg:k(0, 1 / fqc / 8, -p4 / 2, 1 / fqc / 4, p4 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  ashape:a = rand:a(kshape)
  gdrum = ashape

endin
</CsInstruments>
<CsScore>
// SINE

t 0 600

// DRUM 1
//   Start  Dur  Amp    Pitch PreFilter  TubeLength  Feedback1  Feedback2  Length  Width
// WOOD BLOCK
// I9  0     1  500     9.00   1000           4          3.0       4.8       1       .5
// I9  +     1  500     9.00   1000           4          3.0       4.8       1       .5
// BELL
// I9  .     4  500     8.05   1500           4          3.1       4.1       1       .2
// I9  .     4  400     8.00   1500           4          3.1       4.1       1       .2
// HEAVY GLASS
// I9  .     2  450     8.05   700            4          3.2       4.5       1       .5
// RESONANT TONE
// I9  .     .  500     8.05  1500            4          3.1       4.0       1       .8
// I9  .     .  .       8.05  1500            4          3.1       4.0       1       .8
// LATIN DRUM
// I9  .     .  .       8.00  1000            4          3.2       4.3       1       .7

// DRUMSTICK
//   Start  Dur  Amp  Pitch  PreFilter
// WOOD BLOCK
// i8  0      1   2      9.00      400
// i8  +      1   1.5    9.00      400
// Bell
// i8  .      4    .7    9.06      700
// i8  .      4    .7    9.00      700
// HEAVY GLASS
// i8  .      2   1.7   10.00      600
// RESONANT TONE
// i8  .      2   1.2    9.06      600
// i8  .      2   1.1    8.06      700
// LATIN DRUM
// i8  .      2   .5     7.06      850

// BELL
//  Start Dur Amp Pitch PreFilter TubeLength Feedback1 Feedback2 Length Width
i 9 0     4.1 50  8.00  5000      4          3.3       3.0       1      .2
i 9 +     4   .   .     5000      4          3.2       3.0       1      .2
i 9 .     .   .   .     5000      4          3.1       3.5       1      .21
i 9 .     .   .   .     5000      4          3.0       3.5       1      .21

// BELL
i 10 0.1 1 .7 7.00
i 10 +   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
</CsScore>
</CsoundSynthesizer>
