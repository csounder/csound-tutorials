<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3505-modern.csd: Et Vitam Venturi III
// Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 2048, 10, 1)  // SINE
Curve@global:i   = ftgen(2, 0, 512, 8, 0, 256, .3, 256, 1, 256, 2)  // LOUDNESS CURVE
Bells@global:i   = ftgen(3, 0, 8, -2, .44, .42, .39, .37, .31, .29, .24, .22)  // THE EIGHT BELLS: MODULATOR FREQUENCIES
Quarter@global:i = ftgen(4, 0, 8193, -9, .25, 1, 0)  // A QUARTER OF A SINE, FOR THE PANNING

gfreq1@global:i = 400     // the first pitch, from 350 to 500 HZ
gcar@global:i = 1         // modulation: 1 = little, 2 = little, variable, 3 = a lot, 4 = a lot, variable
gcar1@global:i = (gcar == 1 ? 0.38 : 1.1)

instr 1                   // the fundamental
  tigoto skip             // a tied note keeps its frequency
  freq:i = gfreq1
  if p4 == 2 igoto over
  iamp:i = 0.24
  ipan:i = 1
  camp:i = (gcar > 2 ? 0.3 : 0)
  igoto skip
over:
  iamp = 0.382
  ipan = 2
  camp = (gcar > 2 ? 0.7 : 0.2)
skip:
  kamp:k = linen:k(1, p6, p3, p7)
  kamp = table:k(kamp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, camp * 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(kamp * freq * 0.0086, 500, -0.5) // random frequency modulation
  a1:a = foscil(iamp * kamp, freq + krand, 1, 1, amp2 * camp, 1, -1)
  kpan:k = (ipan == 1 ? amp2 * 0.5 : 1 - (amp2 * 0.5))
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outch 1, a2, 2, a3
  if p3 < 99 goto fin
  ihold
fin:
endin

instr 2, 3                // the bells. each one changes the frequency of the next
  tigoto skip
  freq:i = gfreq1
  ipan:i = (p4 < 20 ? 1 : 2)
  camp:i = (int(gcar * 0.5) == (gcar * 0.5) ? p8 : gcar1)
  camp = (gcar == 2 ? camp * 0.4 : camp)
  div:i = int(p4 / 8)
  fac:i = p4 - (div * 8)  // which of the eight bells
  cfreq:i = table:i(fac, 3)
  cfreq2:i = (p4 > 23 ? -cfreq : cfreq)
  freq2:i = gfreq1 * cfreq2
  freq3:i = gfreq1 + freq2
  // stay between 260 and 1050 HZ
  freq3 = (freq3 > 1050 ? gfreq1 - freq2 : freq3)
  gfreq1 = (freq3 < 260 ? gfreq1 - freq2 : freq3)
skip:
  amp:k = linen:k(1, p6, p3, p7)
  amp = table:k(amp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(amp * freq * 0.0028, 500, -0.5)
  a1:a = foscil(0.424 * amp, freq + krand, 1, cfreq, amp2 * camp, 1, -1)
  kpan:k = (ipan == 1 ? 0.5 - (amp2 * 0.5) : (amp2 * 0.5) + 0.5)
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outch 1, a2, 2, a3
  if p3 < 99 goto fin
  ihold
fin:
endin
</CsInstruments>
<CsScore>
//ins  strt     dur     type  x  rise  fall
i 1    0        14.573  1     0  5     3
i 1    14.573   99      2     0  6     0
i 1    33       3       0     0  0     3
//ins  strt     dur  bell  x  rise  fall  index
i 2    36       99   0     0  7     0     0.845
//ins  strt     dur  bell  x  rise  fall  index
i 3    57.365   99   6     0  7     0     0.832
//ins  strt     dur  bell  x  rise  fall  index
i 2    70       6    0     0  0     6     0
i 2    85.19    99   23    0  7     6     0.948
//ins  strt     dur  bell  x  rise  fall  index
i 3    103      6    0     0  0     6     0
i 3    114.525  99   18    0  7     6     0.903
//ins  strt     dur  bell  x  rise  fall  index
i 2    136      6    0     0  0     6     0
i 2    152.736  99   22    0  7     6     1.165
//ins  strt     dur  bell  x  rise  fall  index
i 3    169      6    0     0  0     6     0
i 3    181.962  99   39    0  7     6     1.022
//ins  strt     dur  bell  x  rise  fall  index
i 2    202      6    0     0  0     6     0
i 2    219.473  99   0     0  7     6     1.191
//ins  strt     dur  bell  x  rise  fall  index
i 3    235      6    0     0  0     6     0
i 3    254.42   99   34    0  7     6     1.084
//ins  strt     dur  bell  x  rise  fall  index
i 2    268      6    0     0  0     6     0
i 2    286.632  99   17    0  7     6     0.891
//ins  strt     dur  bell  x  rise  fall  index
i 3    301      6    0     0  0     6     0
i 3    315.553  99   19    0  7     6     0.777
//ins  strt     dur  bell  x  rise  fall  index
i 2    334      6    0     0  0     6     0
i 2    349.975  99   15    0  7     6     1.072
//ins  strt     dur  bell  x  rise  fall  index
i 3    367      6    0     0  0     6     0
i 3    381.669  99   10    0  7     6     1.013
//ins  strt     dur  bell  x  rise  fall  index
i 2    400      6    0     0  0     6     0
//ins  strt     dur     type  x  rise  fall
i 1    412.694  99      2     0  6     0
//ins  strt     dur  bell  x  rise  fall  index
i 3    432      6    0     0  0     6     0
//ins  strt     dur     type  x  rise  fall
i 1    432      18.12   0     0  0     3
i 1    450.12   99      1     0  5     0
i 1    461      4.5     0     0  0     4.5
</CsScore>
</CsoundSynthesizer>
