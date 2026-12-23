<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3301-modern.csd: One Line through the Set
// Brian Evans. From The Csound Book, CD-ROM chapter 33. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
CMajor@global:i = ftgen(1, 0, 32, -2, 6.00, 6.02, 6.04, 6.05, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.05, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.05, 9.07, 9.09, 9.11)  // FOUR OCTAVES OF C MAJOR

instr 1                      // one plucked string
  ipitch:i = table:i(p5, 1)  // pitch from the table
  env:k = expseg:k(1, 1, 1, 11.5, 0.0001)
  sig:a = pluck(ampdb(p4 - 90) * env, cpspch(ipitch), cpspch(ipitch), 0, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  db  index
i 1    0     12   78  3
i 1    1.6   12   78  4
i 1    3.4   12   78  5
i 1    4.2   12   78  6
i 1    4.4   12   78  7
i 1    4.6   12   78  9
i 1    4.8   12   78  10
i 1    5     12   78  5
i 1    5.2   12   78  27
i 1    5.4   12   78  5
i 1    5.6   12   78  20
i 1    6     12   78  24
i 1    6.2   12   78  2
i 1    6.4   12   78  27
i 1    6.6   12   78  20
i 1    6.8   12   78  15
i 1    7     12   78  3
i 1    7.2   12   78  3
i 1    7.4   12   78  23
i 1    7.6   12   78  9
i 1    7.8   12   78  17
i 1    8     12   78  18
i 1    8.2   12   78  3
i 1    8.4   12   78  26
i 1    8.6   12   78  15
i 1    8.8   12   78  2
i 1    9     12   78  26
i 1    9.2   12   78  8
i 1    9.4   12   78  22
i 1    9.6   12   78  22
i 1    9.8   12   78  20
i 1    10    12   78  19
i 1    10.4  12   78  20
i 1    10.8  12   78  22
i 1    11    12   78  27
i 1    11.2  12   78  25
i 1    11.4  12   78  20
i 1    11.6  12   78  21
i 1    11.8  12   78  24
i 1    12    12   78  24
i 1    12.2  12   78  4
i 1    12.4  12   78  13
i 1    12.6  12   78  15
i 1    12.8  12   78  14
i 1    13    12   78  3
i 1    13.2  12   78  21
i 1    13.4  12   78  6
i 1    13.6  12   78  3
i 1    13.8  12   78  10
i 1    14    12   78  25
i 1    14.2  12   78  21
i 1    14.4  12   78  20
i 1    14.6  12   78  19
i 1    14.8  12   78  18
i 1    15.2  12   78  17
i 1    15.6  12   78  16
i 1    16    12   78  15
i 1    16.6  12   78  14
i 1    17.2  12   78  13
i 1    18.4  12   78  12
i 1    18.6  12   78  11
i 1    19.2  12   78  10
i 1    19.8  12   78  9
</CsScore>
</CsoundSynthesizer>
