<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3703-modern.csd: A Crowd of One Voice
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice1@global:i  = ftgen(1, 0, 16384, 1, "v1.flac", 0, 0, 0)  // THE LETTER A
Voice2@global:i  = ftgen(2, 0, 131072, 1, "v2.flac", 0, 0, 0)  // THE LETTER A
Voice3@global:i  = ftgen(3, 0, 32768, 1, "v3.flac", 0, 0, 0)  // THE LETTER A
Voice8@global:i  = ftgen(8, 0, 131072, 1, "v8.flac", 0, 0, 0)  // THE LETTER Ą
Voice9@global:i  = ftgen(9, 0, 32768, 1, "v9.flac", 0, 0, 0)  // THE LETTER Ą
Voice10@global:i = ftgen(10, 0, 32768, 1, "v10.flac", 0, 0, 0)  // THE LETTER Ą
Voice14@global:i = ftgen(14, 0, 65536, 1, "v14.flac", 0, 0, 0)  // THE LETTER E
Voice15@global:i = ftgen(15, 0, 16384, 1, "v15.flac", 0, 0, 0)  // THE LETTER E
Voice16@global:i = ftgen(16, 0, 32768, 1, "v16.flac", 0, 0, 0)  // THE LETTER E
Voice19@global:i = ftgen(19, 0, 131072, 1, "v19.flac", 0, 0, 0)  // THE LETTER Ę
Voice20@global:i = ftgen(20, 0, 65536, 1, "v20.flac", 0, 0, 0)  // THE LETTER Ę
Voice21@global:i = ftgen(21, 0, 32768, 1, "v21.flac", 0, 0, 0)  // THE LETTER Ę
Voice25@global:i = ftgen(25, 0, 131072, 1, "v25.flac", 0, 0, 0)  // THE LETTER I
Voice26@global:i = ftgen(26, 0, 32768, 1, "v26.flac", 0, 0, 0)  // THE LETTER I
Voice29@global:i = ftgen(29, 0, 65536, 1, "v29.flac", 0, 0, 0)  // THE LETTER O
Voice30@global:i = ftgen(30, 0, 32768, 1, "v30.flac", 0, 0, 0)  // THE LETTER O
Voice34@global:i = ftgen(34, 0, 131072, 1, "v34.flac", 0, 0, 0)  // THE LETTER U
Voice35@global:i = ftgen(35, 0, 65536, 1, "v35.flac", 0, 0, 0)  // THE LETTER U
Voice39@global:i = ftgen(39, 0, 131072, 1, "v39.flac", 0, 0, 0)  // THE LETTER Y
Voice40@global:i = ftgen(40, 0, 32768, 1, "v40.flac", 0, 0, 0)  // THE LETTER Y
Voice41@global:i = ftgen(41, 0, 32768, 1, "v41.flac", 0, 0, 0)  // THE LETTER Y
Voice48@global:i = ftgen(48, 0, 131072, 1, "v48.flac", 0, 0, 0)  // THE LETTER D
Voice59@global:i = ftgen(59, 0, 131072, 1, "v59.flac", 0, 0, 0)  // THE LETTER N
Voice62@global:i = ftgen(62, 0, 131072, 1, "v62.flac", 0, 0, 0)  // THE LETTER S
Voice65@global:i = ftgen(65, 0, 131072, 1, "v65.flac", 0, 0, 0)  // THE LETTER T
Fn102@global:i   = ftgen(102, 0, 256, 7, 1, 256, 1)  // ALWAYS 1

ggain@global:i = 2.6  // level of the whole piece
grev@global:a init 0
gfiltr@global:a init 0

instr 6               // two segments, linear or exponential
  time1:i = p4        // p4: first segment time
  wart1:i = p5        // p5: if equal 1-first segment exponential,
  // if equal .01-first segment linear
  wart2:i = p6        // p6: if equal 1-second segment exponential,
  // if equal .01-second segment linear
  inf:i = p7          // p7: sound file function number
  amp:i = p8          // p8: max frequency in relation to 200
  iff:i = p9          // p9: frequency change function
  iampl:i = p10       // p10: global amplitude
  bal:i = p11         // p11: panorama
  rev:i = p12         // p12: add global reverb or not: 1 yes, 0 no
  filtr:i = p13       // p13: add global filter or not: 1 yes, 0 no
  wart3:i = 1 - wart1
  wart4:i = 1 - wart2
  time2:i = p3 - time1 - 0.1
  ba1:i = bal * iampl
  ba2:i = (1 - bal) * iampl
  expo:k = expseg:k(0.01, time1, wart1, 0.1, wart2, time2, 0.01)
  lin:k = linseg:k(0, time1, wart3, 0.1, wart4, time2, 0)
  freq:k = oscil:k(amp, 1 / p3, iff)
  kampl:k = expo + lin // linear and exponential segment put together
  aout:a = loscil(kampl, freq, inf, 200)
  if filtr == 0 goto cont1
  gfiltr = aout
  goto cont2
cont1:
  outch 1, ggain * (aout * ba1), 2, ggain * (aout * ba2)
cont2:
  if rev == 0 goto cont
  grev = aout
cont:
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  t1    type1  type2  sound  freq  ffn  amp   pan  rev  filt
i 6    0     0.5  0.1   1      1      1      250   102  0.04  0.3  0    0
i 6    0.2   0.5  0.1   1      1      19     250   102  0.04  0.7  0    0
i 6    0.3   0.5  0.1   1      1      48     250   102  0.04  0.3  0    0
i 6    0.4   0.5  0.1   1      1      34     250   102  0.04  0.7  0    0
i 6    0.5   0.5  0.1   1      1      14     250   102  0.04  0.3  0    0
i 6    0.6   0.5  0.1   1      1      29     250   102  0.08  0.7  0    0
i 6    0.7   0.5  0.1   1      1      62     250   102  0.08  0.3  0    0
i 6    0.8   0.5  0.1   1      1      39     250   102  0.08  0.7  0    0
i 6    0.9   0.5  0.1   1      1      8      250   102  0.08  0.3  0    0
i 6    1     0.5  0.1   1      1      25     250   102  0.08  0.7  0    0
i 6    1.2   0.5  0.1   1      1      65     250   102  0.12  0.3  0    0
i 6    1.3   0.5  0.1   1      1      20     250   102  0.12  0.7  0    0
i 6    1.4   0.5  0.2   1      1      59     250   102  0.12  0.3  0    0
i 6    1.5   0.5  0.2   1      1      35     250   102  0.12  0.7  0    0
i 6    1.6   0.5  0.2   1      1      2      250   102  0.12  0.3  0    0
i 6    1.7   0.5  0.2   1      1      30     250   102  0.16  0.7  0    0
i 6    1.8   0.5  0.2   1      1      48     250   102  0.16  0.3  0    0
i 6    1.9   0.5  0.2   1      1      40     250   102  0.16  0.7  0    0
i 6    2     0.5  0.2   1      1      15     250   102  0.16  0.3  0    0
i 6    2.2   0.5  0.2   1      1      26     250   102  0.16  0.7  0    0
i 6    2.3   0.5  0.2   1      1      62     250   102  0.2   0.3  0    0
i 6    2.4   0.5  0.2   1      1      21     250   102  0.2   0.7  0    0
i 6    2.5   0.5  0.2   1      1      9      250   102  0.2   0.3  0    0
i 6    2.6   0.5  0.2   1      1      35     250   102  0.2   0.7  0    0
i 6    2.7   0.5  0.3   1      1      65     250   102  0.2   0.3  0    0
i 6    2.8   0.5  0.3   1      1      30     250   102  0.24  0.7  0    0
i 6    2.9   0.5  0.3   1      1      59     250   102  0.24  0.3  0    0
i 6    3     0.5  0.3   1      1      41     250   102  0.24  0.7  0    0
i 6    3.2   0.5  0.3   1      1      3      250   102  0.24  0.3  0    0
i 6    3.3   0.5  0.3   1      1      26     250   102  0.24  0.7  0    0
i 6    3.4   0.5  0.3   1      1      48     250   102  0.28  0.3  0    0
i 6    3.5   0.5  0.3   1      1      19     250   102  0.28  0.7  0    0
i 6    3.6   0.5  0.3   1      1      16     250   102  0.28  0.3  0    0
i 6    3.7   0.5  0.3   1      1      34     250   102  0.28  0.7  0    0
i 6    3.8   0.5  0.3   1      1      62     250   102  0.28  0.3  0    0
i 6    3.9   0.5  0.3   1      1      29     250   102  0.3   0.7  0    0
i 6    4     0.5  0.35  1      1      10     250   102  0.3   0.3  0    0
i 6    4.2   0.5  0.35  1      1      39     250   102  0.3   0.7  0    0
i 6    4.3   0.5  0.35  1      1      65     250   102  0.3   0.3  0    0
i 6    4.4   0.5  0.35  1      1      25     250   102  0.3   0.7  0    0
i 6    4.5   0.5  0.35  1      1      59     250   102  0.32  0.3  0    0
i 6    4.6   0.5  0.35  1      1      20     250   102  0.32  0.7  0    0
i 6    4.7   0.5  0.35  1      1      1      250   102  0.32  0.3  0    0
i 6    4.8   0.5  0.35  1      1      35     250   102  0.32  0.7  0    0
i 6    4.9   0.5  0.35  1      1      48     250   102  0.32  0.3  0    0
i 6    5     0.5  0.35  1      1      30     250   102  0.34  0.7  0    0
i 6    5.2   0.5  0.35  1      1      14     250   102  0.34  0.3  0    0
i 6    5.3   0.5  0.35  1      1      40     250   102  0.34  0.7  0    0
i 6    5.4   0.5  0.2   1      1      62     250   102  0.34  0.3  0    0
i 6    5.5   0.5  0.2   1      1      26     250   102  0.34  0.7  0    0
i 6    5.6   0.5  0.2   1      1      8      250   102  0.32  0.3  0    0
i 6    5.7   0.5  0.2   1      1      21     250   102  0.32  0.7  0    0
i 6    5.8   0.5  0.2   1      1      65     250   102  0.32  0.3  0    0
i 6    5.9   0.5  0.2   1      1      35     250   102  0.32  0.7  0    0
i 6    6     0.5  0.2   1      1      59     250   102  0.32  0.3  0    0
i 6    6.2   0.5  0.2   1      1      30     250   102  0.3   0.7  0    0
i 6    6.3   0.5  0.2   1      1      2      250   102  0.3   0.3  0    0
i 6    6.4   0.5  0.2   1      1      41     250   102  0.3   0.7  0    0
i 6    6.5   0.5  0.2   1      1      48     250   102  0.3   0.3  0    0
i 6    6.6   0.5  0.2   1      1      26     250   102  0.3   0.7  0    0
i 6    6.7   0.5  0.2   1      1      15     250   102  0.28  0.3  0    0
i 6    6.8   0.5  0.3   1      1      19     250   102  0.28  0.7  0    0
i 6    6.9   0.5  0.3   1      1      62     250   102  0.28  0.3  0    0
i 6    7     0.5  0.3   1      1      34     250   102  0.28  0.7  0    0
i 6    7.2   0.5  0.3   1      1      9      250   102  0.28  0.3  0    0
i 6    7.3   0.5  0.3   1      1      29     250   102  0.26  0.7  0    0
i 6    7.4   0.5  0.3   1      1      65     250   102  0.26  0.3  0    0
i 6    7.5   0.5  0.3   1      1      39     250   102  0.26  0.7  0    0
i 6    7.6   0.5  0.3   1      1      59     250   102  0.26  0.3  0    0
i 6    7.7   0.5  0.3   1      1      25     250   102  0.26  0.7  0    0
i 6    7.8   0.5  0.3   1      1      3      250   102  0.24  0.3  0    0
i 6    7.9   0.5  0.3   1      1      20     250   102  0.24  0.7  0    0
i 6    8     0.5  0.3   1      1      48     250   102  0.24  0.3  0    0
i 6    8.2   0.5  0.1   1      1      35     250   102  0.24  0.7  0    0
i 6    8.3   0.5  0.1   1      1      16     250   102  0.24  0.3  0    0
i 6    8.4   0.5  0.1   1      1      30     250   102  0.22  0.7  0    0
i 6    8.5   0.5  0.1   1      1      62     250   102  0.22  0.3  0    0
i 6    8.6   0.5  0.1   1      1      40     250   102  0.22  0.7  0    0
i 6    8.7   0.5  0.1   1      1      10     250   102  0.22  0.3  0    0
i 6    8.8   0.5  0.1   1      1      26     250   102  0.22  0.7  0    0
i 6    8.9   0.5  0.1   1      1      65     250   102  0.2   0.3  0    0
i 6    9     0.5  0.1   1      1      21     250   102  0.2   0.7  0    0
i 6    9.1   0.5  0.1   1      1      59     250   102  0.2   0.3  0    0
i 6    9.2   0.5  0.1   1      1      35     250   102  0.2   0.7  0    0
i 6    9.3   0.5  0.1   1      1      1      250   102  0.2   0.3  0    0
i 6    9.4   0.5  0.2   1      1      30     250   102  0.18  0.7  0    0
i 6    9.5   0.5  0.2   1      1      48     250   102  0.18  0.3  0    0
i 6    9.6   0.5  0.2   1      1      41     250   102  0.18  0.7  0    0
i 6    9.7   0.5  0.2   1      1      14     250   102  0.18  0.3  0    0
i 6    9.8   0.5  0.2   1      1      26     250   102  0.18  0.7  0    0
i 6    9.9   0.5  0.2   1      1      62     250   102  0.16  0.3  0    0
i 6    10    0.5  0.2   1      1      19     250   102  0.16  0.7  0    0
i 6    10.2  0.5  0.2   1      1      8      250   102  0.16  0.3  0    0
i 6    10.3  0.5  0.2   1      1      34     250   102  0.16  0.7  0    0
</CsScore>
</CsoundSynthesizer>
