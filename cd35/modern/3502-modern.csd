<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3502-modern.csd: Gifts
// Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // SINE
Sones@global:i = ftgen(2, 0, 1024, -8, 0, 256, .3, 256, 1, 256, 3.33, 256, 11)  // LOUDNESS CURVE
Cloud@global:i = ftgen(3, 0, 512, 10, 1, 0, -.111, 0, .04)  // PARTIALS 3 AND 5

gfreq@global:i = 90              // HZ, the fundamental at the end
gfreq1@global:i = 0
gfreq2@global:i = 0
gfreq3@global:i = 0
gfreq4@global:i = 0
gfreq5@global:i = 0
gfreq6@global:i = 0
gamp@global:i = 0
gcloud@global:i = 0
gcloud2@global:i = 0
gcloud3@global:i = 0
gout@global:a init 0
gout1@global:a init 0

instr 1                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  gfreq1 = (p4 == -1 ? gfreq1 : gfreq * p4)
  gfreq1 = (p4 > 40 ? p4 : gfreq1)
  a1:a = oscili:a(k1 + k2, gfreq1, 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 2                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  ifreq:i = (p4 == -1 ? gfreq2 : gfreq * p4)
  ifreq = (p4 > 40 ? p4 : ifreq)
  freq2:i = gfreq * p4
  if p8 == 0 goto noglis
  kfreq:k = line:k(gfreq2, p3, freq2)
noglis:
  gfreq2 = (p8 == 1 ? freq2 : ifreq)
  a1:a = oscili:a(k1 + k2, (p8 == 1 ? kfreq : ifreq), 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 3                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  ifreq:i = (p4 == -1 ? gfreq3 : gfreq * p4)
  ifreq = (p4 > 40 ? p4 : ifreq)
  freq2:i = gfreq * p4
  if p8 == 0 goto noglis
  kfreq:k = line:k(gfreq3, p3, freq2)
noglis:
  gfreq3 = (p8 == 1 ? freq2 : ifreq)
  a1:a = oscili:a(k1 + k2, (p8 == 1 ? kfreq : ifreq), 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 4                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  ifreq:i = (p4 == -1 ? gfreq4 : gfreq * p4)
  ifreq = (p4 > 40 ? p4 : ifreq)
  freq2:i = gfreq * p4
  if p8 == 0 goto noglis
  kfreq:k = line:k(gfreq4, p3, freq2)
noglis:
  gfreq4 = (p8 == 1 ? freq2 : ifreq)
  a1:a = oscili:a(k1 + k2, (p8 == 1 ? kfreq : ifreq), 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 5                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  ifreq:i = (p4 == -1 ? gfreq5 : gfreq * p4)
  ifreq = (p4 > 40 ? p4 : ifreq)
  freq2:i = gfreq * p4
  if p8 == 0 goto noglis
  kfreq:k = line:k(gfreq5, p3, freq2)
noglis:
  gfreq5 = (p8 == 1 ? freq2 : ifreq)
  a1:a = oscili:a(k1 + k2, (p8 == 1 ? kfreq : ifreq), 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 6                          // a voice of the drone
  k1:k = linen:k(1, p6, p3, p7)
  k1 = tablei:k(k1 * 512, 2)     // the loudness curve
  k2:k = randi:k(k1 * 0.06, 50)  // a little noise in the amplitude
  // p4 is a frequency, or a multiple of 90 HZ. -1: the frequency before
  ifreq:i = (p4 == -1 ? gfreq6 : gfreq * p4)
  ifreq = (p4 > 40 ? p4 : ifreq)
  freq2:i = gfreq * p4
  if p8 == 0 goto noglis
  kfreq:k = line:k(gfreq6, p3, freq2)
noglis:
  gfreq6 = (p8 == 1 ? freq2 : ifreq)
  a1:a = oscili:a(k1 + k2, (p8 == 1 ? kfreq : ifreq), 1, -1)
  if p3 < 99 goto fin
  ihold                          // hold until the next note of this instrument
fin:
  outall a1 * p5 * 0.077
endin

instr 7                          // the cloud: three notes, and their echo
  gamp = (p5 > 0 ? p5 : gamp)
  gcloud = (p4 > 3 ? p4 : gcloud)
  gcloud2 = (p4 == 2 ? p6 * gcloud : gcloud2)
  gcloud3 = (p4 == 3 ? p6 * gcloud : gcloud3)
  freq:i = gcloud
  freq = (abs(p4) == 2 ? gcloud2 : freq)
  freq = (abs(p4) == 3 ? gcloud3 : freq)
  k1:k = linen:k(1, 0.016, 0.16, 0.144)
  k1 = tablei:k(k1 * 512, 2)
  a1:a = oscili:a(k1, freq, 3)
  ampfac:i = 0.74 * (p4 < 0 ? gamp * 0.22 : gamp)
  if p4 < 0 goto echo
  gout = gout + a1 * ampfac
  goto done
echo:
  gout1 = gout1 + a1 * ampfac
done:
endin

instr 8                          // reverb for the clouds only
  a1:a = reverb(gout, 5)
  a2:a = reverb(gout1, 5)
  outall gout + a1 * 0.025 + gout1 + a2 * 0.06
  gout = 0
  gout1 = 0
endin
</CsInstruments>
<CsScore>
//ins  strt     dur     freq  amp  rise  fall
i 1    10.008   99      724   1    6     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    39.352   99      541    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    6.699    99      430    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    37.119   99      338    1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    0        80      262     1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    42.325   99      102     1    6     0     0
//ins  strt     dur     freq  amp  rise  fall
i 1    80       30.281  -1    1    0     4
i 1    110.281  99      282   1    6     4
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    80       32.402  -1     1    0     4     0
i 2    112.402  99      254    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    80       27.464  -1     1    0     4     0
i 3    107.464  99      377    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    80       10.186  -1     1    0     4     0
i 4    90.186   99      204    1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    80       16.364  -1      1    0     4     0
i 5    96.364   99      361     1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    80       29.856  -1      1    0     4     0
i 6    109.856  99      327     1    6     0     0
//ins  strt     dur     freq  amp  rise  fall
i 1    160      21.979  -1    1    0     4
i 1    181.979  99      375   1    6     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    160      52.365  -1     1    0     4     0
i 2    212.365  99      562    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    160      43.218  -1     1    0     4     0
i 3    203.218  99      452    1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    160      51.416  -1     1    0     4     0
i 4    211.416  99      317    1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    160      32.631  -1      1    0     4     0
i 5    192.631  99      169     1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    160      13.461  -1      1    0     4     0
i 6    173.461  99      262     1    6     0     0
//ins  strt     dur     freq  amp  rise  fall
i 1    240      7.655   -1    1    0     4
i 1    247.655  99      1     1    6     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    240      40.704  -1     1    0     4     0
i 2    280.704  99      2.036  1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    240      13.212  -1     1    0     4     0
i 3    253.212  99      3.948  1    6     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    240      19.193  -1     1    0     4     0
i 4    259.193  99      7.934  1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    240      33.022  -1      1    0     4     0
i 5    273.022  99      16.138  1    6     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    240      60.892  -1      1    0     4     0
i 6    300.892  99      32.396  0.2  6     0     0
//ins  strt     dur     freq  amp  rise  fall
i 1    320      70      -1    1    0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    320      20.672  -1     1    0     0     0
i 2    340.672  20      2      1    0     0     1
i 2    360.672  99      -1     1    0     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    320      12.478  -1     1    0     0     0
i 3    332.478  20      4      1    0     0     1
i 3    352.478  99      -1     1    0     0     0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    320      15.039  -1     1    0     0     0
i 4    335.039  20      8      1    0     0     1
i 4    355.039  99      -1     1    0     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    320      10.141  -1      1    0     0     0
i 5    330.141  20      16      1    0     0     1
i 5    350.141  99      -1      1    0     0     0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    320      11.721  -1      0.2  0     0     0
i 6    331.721  20      32      0.2  0     0     1
i 6    351.721  99      -1      0.2  0     0     0
//ins  strt     dur   note  amp    ratio
i 7    66.184   0.16  652   0.9    0
i 7    66.449   0.16  2     0      1.325
i 7    66.697   0.16  3     0      1.737
i 7    68.831   0.16  -1    0      0
i 7    69.108   0.16  -2    0      0
i 7    69.351   0.16  -3    0      0
i 7    142.595  0.16  634   0.767  0
i 7    142.809  0.16  2     0      1.106
i 7    143.11   0.16  3     0      1.85
i 7    146.142  0.16  -1    0      0
i 7    146.381  0.16  -2    0      0
i 7    201.863  0.16  688   0.868  0
i 7    202.083  0.16  2     0      1.463
i 7    202.283  0.16  3     0      1.813
i 7    205.915  0.16  -1    0      0
i 7    206.215  0.16  -2    0      0
i 7    206.421  0.16  -3    0      0
i 7    229.451  0.16  792   0.693  0
i 7    229.676  0.16  2     0      1.359
i 7    229.998  0.16  3     0      1.857
i 7    232.674  0.16  -1    0      0
i 7    232.875  0.16  -2    0      0
i 7    233.099  0.16  -3    0      0
i 7    254.402  0.16  683   0.705  0
i 7    254.595  0.16  2     0      1.511
i 7    254.925  0.16  3     0      1.637
i 7    287.639  0.16  838   0.757  0
i 7    287.849  0.16  2     0      1.15
i 7    288.079  0.16  3     0      1.88
i 7    290.523  0.16  -1    0      0
i 7    290.734  0.16  -2    0      0
i 7    290.987  0.16  -3    0      0
i 7    315.561  0.16  987   0.789  0
i 7    315.753  0.16  2     0      1.265
i 7    315.961  0.16  3     0      1.746
i 7    320.988  0.16  -1    0      0
i 7    321.215  0.16  -2    0      0
i 7    337.482  0.16  922   0.828  0
i 7    337.762  0.16  2     0      1.357
i 7    338.106  0.16  3     0      1.797
i 7    340.879  0.16  -1    0      0
i 7    341.165  0.16  -2    0      0
i 7    341.357  0.16  -3    0      0
i 7    354.071  0.16  645   0.989  0
i 7    354.305  0.16  2     0      1.063
i 7    354.607  0.16  3     0      1.686
i 7    357.199  0.16  -2    0      0
i 7    366.347  0.16  515   0.65   0
i 7    366.601  0.16  2     0      1.048
i 7    366.848  0.16  3     0      1.656
i 7    371.441  0.16  -1    0      0
i 7    371.923  0.16  -3    0      0
//ins  strt  dur
i 8    65.1  320.44
//ins  strt     dur     freq  amp  rise  fall
i 1    390      15      -1    1    0     15
//ins  strt     dur     freq   amp  rise  fall  glis
i 2    390      15      -1     1    0     15    0
//ins  strt     dur     freq   amp  rise  fall  glis
i 3    390      15      -1     1    0     15    0
//ins  strt     dur     freq   amp  rise  fall  glis
i 4    390      15      -1     1    0     15    0
//ins  strt     dur     freq    amp  rise  fall  glis
i 5    390      15      -1      1    0     15    0
//ins  strt     dur     freq    amp  rise  fall  glis
i 6    390      15      -1      0.2  0     15    0
</CsScore>
</CsoundSynthesizer>
