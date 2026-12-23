<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3504-modern.csd: The Twelve Colors of Lux Hominum
// Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 2048, 10, 1)  // SINE
Triangle@global:i = ftgen(2, 0, 2048, 9, 1, 1, 0, 3, .111, 180, 5, .004, 0)  // PSEUDO-TRIANGLE
Sones@global:i    = ftgen(5, 0, 512, -8, 0, 256, .3, 256, 1, 256, 3.33, 256, 11)  // LOUDNESS CURVE
Modfreq@global:i  = ftgen(6, 0, 16, -2, .5, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12)  // MODULATOR FREQUENCIES
Colors1@global:i  = ftgen(7, 0, 32, -2, .5, 1.05, 2, 1.35, 1, 1.05, .5, .75, 2, .95, 1, .9, .5, 1.15, 2, 1.25, 1, 1.3, .5, 1.3, 2, 1.45, 1, 1.15)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1
Colors2@global:i  = ftgen(8, 0, 32, -2, 1, 1.3, .5, .95, 2, 1, 1, .85, .5, .9, 2, 1.2, 1, 1.4, .5, 1.1, 2, 1.1, 1, 1.25, .5, 1.4, 2, 1.45)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2
Colors3@global:i  = ftgen(9, 0, 32, -2, 2, .9, 1, 1.05, .5, .95, 2, .9, 1, .95, .5, 1.1, 2, 1.1, 1, 1.2, .5, 1.25, 2, 1.2, 1, 1.15, .5, 1.15)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3
Colors4@global:i  = ftgen(10, 0, 32, -2, .5, .85, 2, .95, 1, 1.3, .5, .8, 2, 1.05, 1, .85, .5, .8, 2, 1.15, 1, 1.2, .5, 1.15, 2, 1.2, 1, 1.3)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1, TRIANGLE
Colors5@global:i  = ftgen(11, 0, 32, -2, 1, 1, .5, 1.15, 2, .9, 1, 1, .5, .8, 2, .95, 1, 1, .5, .95, 2, 1, 1, 1.15, .5, 1.05, 2, 1.15)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2, TRIANGLE
Colors6@global:i  = ftgen(12, 0, 32, -2, 2, 1.05, 1, 1.1, .5, 1.1, 2, .85, 1, .9, .5, .95, 2, 1.1, 1, 1.15, .5, 1.2, 2, 1.25, 1, 1.1, .5, 1.2)  // CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3, TRIANGLE
Quarter@global:i  = ftgen(13, 0, 8193, -9, .25, 1, 0)  // A QUARTER OF A SINE, FOR THE PANNING

gtrans@global:i = 0                  // transposition, from -.25 to .58 octaves
gwave@global:i = 1                   // wave of the modulator: 1 = sine, 2 = pseudo-triangle
gvers@global:i = 1                   // version: 1, 2 or 3, with different modulation indexes

instr 3, 4                           // the bells: FM with 12 tone colors
  amp:k = linen:k(1, 1.5, p3, 2)
  amp2:k = table:k(amp * 511, 5)
  itab:i = (gwave == 1 ? gvers + 6 : gvers + 9)
  car:i = table:i(p4 * 2 - 2, itab)  // carrier: .5, 1 or 2 times the frequency
  amult:i = table:i(p4 * 2 - 1, itab) // its amplitude
  amp3:k = amp2 * amult
  amp4:k = randi:k(amp3 * 0.04, 22)
  mod:i = table:i(p4 - 1, 6)         // modulator: .5 to 12 times the frequency
  freq:i = cpsoct(8 + gtrans)
  freqc:i = freq * car
  freqm:i = freq * mod
  index:k = randi:k(0.15, 20)
  a1:a = oscil:a(freqm * amp * (4.85 + index), freqm, gwave)
  a2:a = oscil:a(0.43 * (amp3 + amp4), freqc + a1, 1)
  kpan:k = linseg:k(0.5, 1.5, 1, p3 - 3.5, 1, 2, 0.85)
  a3:a, a4:a, a5:a, a6:a pan a2, (p1 == 3 ? 1 - kpan : kpan), 1, 13, 1
  outch 1, a3, 2, a4
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  color
i 3    0     5    1
//ins  strt  dur  color
i 4    4.5   5    7
//ins  strt  dur  color
i 3    9     5    2
//ins  strt  dur  color
i 4    13.5  5    8
//ins  strt  dur  color
i 3    18    5    3
//ins  strt  dur  color
i 4    22.5  5    9
//ins  strt  dur  color
i 3    27    5    4
//ins  strt  dur  color
i 4    31.5  5    10
//ins  strt  dur  color
i 3    36    5    5
//ins  strt  dur  color
i 4    40.5  5    11
//ins  strt  dur  color
i 3    45    5    6
//ins  strt  dur  color
i 4    49.5  5    12
</CsScore>
</CsoundSynthesizer>
