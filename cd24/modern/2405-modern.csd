<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2405-modern.csd: Any Order from 1 to 5
// Themis Katsianos. From The Csound Book, CD-ROM chapter 24. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Butterworth@global:i = ftgen(1, 0, 64, -2, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1.4142136, 1, 0, 0, 0, 1, 2, 2, 1, 0, 0, 1, 2.6131259, 3.4142136, 2.6131259, 1, 0, 1, 3.2360680, 5.2360680, 5.2360680, 3.2360680, 1)  // TABLE 3
Chebyshev@global:i   = ftgen(2, 0, 64, -2, 0, 0, 0, 0, 0, 0, 1.9652267, 1, 0, 0, 0, 0, 1.1025103, 1.0977343, 1, 0, 0, 0, 0.4913067, 1.2384092, 0.9883412, 1, 0, 0, 0.2756276, 0.7426194, 1.4539248, 0.9528114, 1, 0, 0.1228267, 0.5805342, 0.9743961, 1.6888160, 0.9368201, 1)  // TABLE 5
Order1@global:i      = ftgen(11, 0, 64, -2, 1, 1, 1, -1)  // TABLE 1, ORDER 1
Order2@global:i      = ftgen(12, 0, 64, -2, 1, 2, 1, 1, 0, -1, 1, -2, 1)  // TABLE 1, ORDER 2
Order3@global:i      = ftgen(13, 0, 64, -2, 1, 3, 3, 1, 1, 1, -1, -1, 1, -1, -1, 1, 1, -3, 3, -1)  // TABLE 1, ORDER 3
Order4@global:i      = ftgen(14, 0, 64, -2, 1, 4, 6, 4, 1, 1, 2, 0, -2, -1, 1, 0, -2, 0, 1, 1, -2, 0, 2, -1, 1, -4, 6, -4, 1)  // TABLE 2, ORDER 4
Order5@global:i      = ftgen(15, 0, 64, -2, 1, 5, 10, 10, 5, 1, 1, 3, 2, -2, -3, -1, 1, 1, -2, -2, 1, 1, 1, -1, -2, 2, 1, -1, 1, -3, 2, 2, -3, 1, 1, -5, 10, -10, 5, -1)  // TABLE 2, ORDER 5

instr 1                 // any order from 1 to 5
  cut:i, order:i, fn:i, high:i = p4, p5, p6, p7
  w:i = $M_PI * cut / sr
  c:i = high == 1 ? tan(w) : 1 / tan(w)                 // Table 4
  num:i[] init 6
  den:i[] init 6
  col:i = 0
  while col <= order do                                 // Tables 1 and 2
    odd:i = high == 1 && col % 2 == 1 ? -1 : 1
    num[col] = odd * table:i(order * 6, fn) * table:i(col, 10 + order)
    row:i = 0
    while row <= order do
      den[col] = den[col] + odd * table:i(order * 6 + row, fn) * c ^ row * table:i(row * (order + 1) + col, 10 + order)
      row += 1
    od
    col += 1
  od
  d:i = den[0]
  in:a = diskin2:a("test_sound.wav", 1, 0, 1)
  filt:a = filter2:a(in, 6, 5, num[0]/d, num[1]/d, num[2]/d, num[3]/d, num[4]/d, num[5]/d, den[1]/d, den[2]/d, den[3]/d, den[4]/d, den[5]/d)
  env:a = linseg:a(0, .02, 1, p3 - .04, 1, .02, 0)
  outall(filt * env * p8)
endin
</CsInstruments>
<CsScore>
// BUTTERWORTH LOW-PASS, ORDERS 1 TO 5
//ins  strt  dur  cutoff  order  type  high  gain
i 1    0     1    700     1      1     0     1.1
i 1    1     1    700     2      1     0     1.1
i 1    2     1    700     3      1     0     1.1
i 1    3     1    700     4      1     0     1.1
i 1    4     1    700     5      1     0     1.1

// CHEBYSHEV LOW-PASS, ORDERS 1 TO 5
//ins  strt  dur  cutoff  order  type  high  gain
i 1    5     1    700     1      2     0     1
i 1    6     1    700     2      2     0     1
i 1    7     1    700     3      2     0     1
i 1    8     1    700     4      2     0     1
i 1    9     1    700     5      2     0     1

// BUTTERWORTH HIGH-PASS, ORDERS 1 TO 5
//ins  strt  dur  cutoff  order  type  high  gain
i 1    10    1    1500    1      1     1     1.4
i 1    11    1    1500    2      1     1     1.4
i 1    12    1    1500    3      1     1     1.4
i 1    13    1    1500    4      1     1     1.4
i 1    14    1    1500    5      1     1     1.4
</CsScore>
</CsoundSynthesizer>
