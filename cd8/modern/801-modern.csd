<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 801-modern.csd: A Bach Score and an Arrangement
// Michael Gogins. From The Csound Book, CD-ROM chapter 8. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 1                          // voice 1: plucked string
  att:i = 0.012
  rel:i = 0.075
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 7.616e-05  // scaled to a full scale of 1
  env:k = expseg:k(0.00001, att, amp, sus, amp, rel, 0.00001)
  sig1:a = pluck(1, freq, freq * 1.002, 0, 1)
  sig2:a = pluck(1, freq * 1.003, freq, 0, 1)
  pluckout:a = (sig1 + sig2) * env
  outch 1, pluckout * (1 - p6) / 2, 2, pluckout * (1 + p6) / 2
endin

instr 2                          // voice 2: FM low index
  mod:i = 6.166667
  fmamp:i = 3
  ndx:i = 0.05
  att:i = 0.015
  rel:i = 0.125
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0.03
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  car:i = 0.998
  carb:i = 1.002
  amp:i = ampdb(p5) * 3.23e-05   // scaled to a full scale of 1
  indenv:k = expseg:k(0.00001, att, 1, sus, 0.1, rel, 0.00001)
  index:k = indenv * ndx * fmamp
  outa:a = foscili(amp, freq, car, mod, index, 1)
  outb:a = foscili(amp, freq, carb, mod, index, 1)
  fmout:a = (outa + outb) * indenv * 2.556
  outch 1, fmout * (1 - p6) / 2, 2, fmout * (1 + p6) / 2
endin

instr 3, 4                       // voices 3 and 4: guitar
  att:i = 0.015
  rel:i = 0.065
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  iamp:i = ampdb(p5) * 9.16e-05  // scaled to a full scale of 1
  kamp:k = linseg:k(0.0, att, iamp, sus, iamp, rel, 0.0)
  sig:a = pluck(kamp, freq, freq, 0, 1)
  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 100)
  af3:a = reson(sig, 440, 80)
  aout:a = balance2(0.6 * af1 + af2 + 0.6 * af3 + 0.4 * sig, sig)
  outch 1, aout * (1 - p6) / 2, 2, aout * (1 + p6) / 2
endin
</CsInstruments>
<CsScore>
//ins  strt      dur   octave   dB    pan
i 1    0         0.75  9.08333  55.0  -0.5
i 1    0         0.25  6.5      30.0  -0.5
i 1    0         0.25  6.5      30.0  -0.5
i 1    0         5     5.5      80    -0.5
i 1    0.729927  0.75  8.5      55.0  -0.5
i 1    1.45985   0.75  8.75     55.0  -0.5
i 1    2.18978   0.75  9.08333  55.0  -0.5
i 1    2.91971   1     9.16667  55.0  -0.5
i 1    3.64964   0.25  9.08333  55.0  -0.5
i 1    4.0146    0.25  8.91667  55.0  -0.5
i 1    4.37956   1.25  8.75     55.0  -0.5
i 1    5         5     6        80    -0.5
i 1    5.29197   0.25  8.66667  55.0  -0.5
i 1    5.47445   0.25  8.75     55.0  -0.5
i 1    5.65693   0.25  8.91667  55.0  -0.5
i 1    5.83942   1.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    5.83942  1        8.5      55.0  0.4
i 2    6.56934  1        8.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    6.75182   0.25  9.16667  55.0  -0.5
i 1    6.93431   0.25  9.08333  55.0  -0.5
i 1    7.11679   0.25  9        55.0  -0.5
i 1    7.29927   1.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    7.29927  1        8.33333  55.0  0.4
i 2    8.0292   1        8.66667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    8.21168   0.25  9.16667  55.0  -0.5
i 1    8.39416   0.25  9.08333  55.0  -0.5
i 1    8.57664   0.25  9        55.0  -0.5
i 1    8.75912   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    8.75912  1        8.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    9.12409   0.25  9.5      55.0  -0.5
i 1    9.48905   0.25  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    9.48905  0.5      8.66667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    9.85401   0.75  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    9.85401  0.5      8.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    10        5     6.5      80    -0.5
//ins  strt     dur      octave   dB    pan
i 2    10.219   1.25     8.41667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    10.5839   0.25  8.66667  55.0  -0.5
i 1    10.9489   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    11.1314  0.25     8.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    11.3139   0.75  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    11.3139  0.25     8.25     55.0  0.4
i 2    11.4964  0.25     8.41667  55.0  0.4
i 2    11.6788  1.25     8.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    12.0438   0.25  8.75     55.0  -0.5
i 1    12.4088   1.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    12.5912  0.25     8.33333  55.0  0.4
i 2    12.7737  0.25     8.5      55.0  0.4
i 2    12.9562  0.25     8.66667  55.0  0.4
i 2    13.1387  1.25     8.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    13.5036   0.25  9.08333  55.0  -0.5
i 1    13.8686   1.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    14.0511  0.25     8.66667  55.0  0.4
i 2    14.2336  0.25     8.75     55.0  0.4
i 2    14.4161  0.25     8.91667  55.0  0.4
i 2    14.5985  1.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    14.5985  1        8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    14.9635   0.25  9.33333  55.0  -0.5
i 1    15        5     7        80    -0.5
i 1    15.3285   1.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    15.3285  1        7.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    15.5109  0.25     8.91667  55.0  0.4
i 2    15.6934  0.25     8.75     55.0  0.4
i 2    15.8759  0.25     8.66667  55.0  0.4
i 2    16.0584  1.25     8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    16.0584  1        7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    16.4234   0.25  9.08333  55.0  -0.5
i 1    16.6058   0.25  8.91667  55.0  -0.5
i 1    16.7883   1.25  8.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    16.7883  1        8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    16.9708  0.25     8.66667  55.0  0.4
i 2    17.1533  0.25     8.5      55.0  0.4
i 2    17.3358  0.25     8.41667  55.0  0.4
i 2    17.5182  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    17.5182  1        8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    17.7007   0.25  9.75     55.0  -0.5
i 1    17.8832   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    17.8832  0.5      8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    18.0657   0.25  9.5      55.0  -0.5
i 1    18.2482   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    18.2482  0.5      8.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    18.2482  0.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    18.4307   0.25  9.75     55.0  -0.5
i 1    18.6131   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    18.6131  1        8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    18.6131  0.5      7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    18.7956   0.25  9.66667  55.0  -0.5
i 1    18.9781   1     10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    18.9781  1.25     7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    19.3431  0.5      8.08333  55.0  0.4
i 2    19.708   1.25     8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    19.8905  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    20        5     7.5      80    -0.5
i 1    20.073    0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    20.073   0.25     7.75     55.0  -0.2
i 3    20.2555  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    20.438    2     8.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    20.438   1.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    20.438   1     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    20.6204  0.25     8.58333  55.0  0.4
i 2    20.8029  0.25     8.5      55.0  0.4
i 2    20.9854  0.25     8.41667  55.0  0.4
i 2    21.1679  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    21.1679  1     7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    21.3504  0.25     8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    21.5328  1        9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    21.5328  0.25     8.08333  55.0  -0.2
i 3    21.7153  0.25     8        55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    21.8978   0.25  8.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    21.8978  1.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    21.8978  1     7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    22.2628   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    22.2628  0.25     9.33333  55.0  0.4
i 2    22.4453  0.25     9.25     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    22.6277   1.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    22.6277  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    22.6277  1     7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    22.8102  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    22.8102  0.25     8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    22.9927  0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    22.9927  0.25     8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    23.1752  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    23.1752  0.25     8        55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    23.3577  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    23.3577  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    23.3577  1     7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    23.5401   0.25  9.33333  55.0  -0.5
i 1    23.7226   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    23.7226  0.75     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    23.7226  0.5      8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    23.9051   0.25  9.08333  55.0  -0.5
i 1    24.0876   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    24.0876  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    24.0876  0.5   7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    24.2701   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    24.2701  0.25     9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    24.4526   0.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    24.4526  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    24.4526  1        8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    24.4526  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    24.635   0.25     8.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    24.8175   1.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    24.8175  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    24.8175  1.25  7.41667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    25        5     8        80    -0.5
//ins  strt     dur      octave   dB    pan
i 2    25       0.25     9.08333  55.0  0.4
i 2    25.1825  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    25.1825  0.5      7.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    25.365   0.25     8.91667  55.0  0.4
i 2    25.5474  1.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    25.5474  0.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    25.7299   0.25  9.41667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    25.7299  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    25.9124   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    25.9124  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    25.9124  0.25  7.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    26.0949   0.25  9.66667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    26.0949  0.25  7.41667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    26.2774   1.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    26.2774  0.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    26.2774  1.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    26.4599  0.25     7.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    26.6423  0.25     8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    26.6423  0.25     7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    26.8248  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    26.8248  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    27.0073  1.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    27.0073  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    27.1898  0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    27.3723   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    27.3723  0.25  7.16667  55.0  0.6
i 4    27.5547  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    27.7372   1.25  9.16667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    27.7372  1.25  6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    27.9197  0.25     7.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    28.1022  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    28.1022  0.25     7.66667  55.0  -0.2
i 3    28.2847  0.25     7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    28.4672  1.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    28.4672  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    28.6496  0.25  7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    28.8321   0.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    28.8321  0.25  7.08333  55.0  0.6
i 4    29.0146  0.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    29.1971   1.25  9.08333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    29.1971  1.25  6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    29.3796  0.25     7.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    29.562   0.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    29.562   0.25     7.5      55.0  -0.2
i 3    29.7445  0.25     7.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    29.927   1.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    29.927   0.5      7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    30        5     8.5      80    -0.5
//ins  strt     dur   octave   dB    pan
i 4    30.1095  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    30.292    0.25  9.16667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    30.292   0.25  6.91667  55.0  0.6
i 4    30.4745  0.25  6.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    30.6569   1.25  8.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    30.6569  1.25  6.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    30.8394  0.25     7.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    31.0219  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    31.0219  0.25     7.41667  55.0  -0.2
i 3    31.2044  0.25     7.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    31.3869  1        8.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    31.3869  0.5      7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    31.5693  0.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    31.7518   0.25  9.08333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    31.7518  0.25  6.75     55.0  0.6
i 4    31.9343  0.25  6.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    32.1168   1     8.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    32.1168  1        8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    32.1168  0.5   6.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    32.2993  0.25     8.08333  55.0  -0.2
i 3    32.4818  0.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    32.4818  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    32.6642  0.25     8.33333  55.0  -0.2
i 3    32.8467  1.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    32.8467  0.5   7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    33.0292  0.25     9.33333  55.0  0.4
i 2    33.2117  0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    33.2117  0.5   6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    33.3942  0.25     9.08333  55.0  0.4
i 2    33.5766  1.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    33.5766  0.5   6.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    33.7591  0.25     8.25     55.0  -0.2
i 3    33.9416  0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    33.9416  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    34.1241  0.25     8.5      55.0  -0.2
i 3    34.3066  1.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    34.3066  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    34.4891  0.25     9.5      55.0  0.4
i 2    34.6715  0.25     9.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    34.6715  0.5   7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    34.854   0.25     9.16667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    35        5     9        80    -0.5
//ins  strt     dur      octave   dB    pan
i 2    35.0365  1.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    35.0365  0.5   6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    35.219   0.25     8.41667  55.0  -0.2
i 3    35.4015  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    35.4015  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    35.5839  0.25     8.66667  55.0  -0.2
i 3    35.7664  1        8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    35.7664  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    35.9489  0.25     9.58333  55.0  0.4
i 2    36.1314  0.25     9.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    36.1314  0.5   7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    36.3139  0.25     9.33333  55.0  0.4
i 2    36.4964  1        9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    36.4964  0.5   6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    36.6788  0.25     8.75     55.0  -0.2
i 3    36.8613  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    36.8613  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    37.0438  0.25     8.5      55.0  -0.2
i 3    37.2263  2.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    37.2263  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    37.4088  0.25     9.16667  55.0  0.4
i 2    37.5912  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    37.5912  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    37.7737  0.25     8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    37.9562   0.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    37.9562  0.5      8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    37.9562  0.25  7.08333  55.0  0.6
i 4    38.1387  0.25  6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    38.3212  0.5      8.58333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    38.3212  0.25  6.91667  55.0  0.6
i 4    38.5036  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    38.6861   0.75  8.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    38.6861  1        8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    38.6861  0.25  7.16667  55.0  0.6
i 4    38.8686  0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    39.0511  0.5      8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    39.0511  0.25  7.5      55.0  0.6
i 4    39.2336  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    39.4161   0.75  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    39.4161  0.25     8.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    39.4161  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    39.4161  1.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    39.5985  0.25     8.83333  55.0  0.4
i 2    39.781   0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    39.781   0.5      8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    39.9635  0.25     8.66667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    40        5     9.5      80    -0.5
i 1    40.146    0.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    40.146   1.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    40.146   1.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    40.3285  0.25  7.58333  55.0  0.6
i 4    40.5109  0.25  7.5      55.0  0.6
i 4    40.6934  0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    40.8759   0.75  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    40.8759  1     7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    41.0584  0.25     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.0584  0.25     8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    41.2409  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.2409  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    41.4234  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.4234  0.25     7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    41.6058   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    41.6058  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.6058  0.25     7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    41.6058  1     7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    41.7883  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.7883  0.25     7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    41.9708   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    41.9708  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    41.9708  1        7.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    42.1533  0.25     8.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    42.3358   1     9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    42.3358  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    42.3358  1     7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    42.5182  0.25     8.5      55.0  0.4
i 2    42.7007  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    42.7007  0.25     8.08333  55.0  -0.2
i 3    42.8832  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    43.0657  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    43.0657  0.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    43.0657  1     7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    43.2482   0.25  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    43.2482  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    43.4307   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    43.4307  1        7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    43.6131   0.25  9.25     55.0  -0.5
i 1    43.7956   1     9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    43.7956  1        8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    43.7956  1     7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    44.1606  0.25     7.66667  55.0  -0.2
i 3    44.3431  0.25     7.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    44.5255  1        8.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    44.5255  0.25     7.66667  55.0  -0.2
i 3    44.708   0.25     7.75     55.0  -0.2
i 3    44.8905  0.75     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    44.8905  0.5   7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    45        5     10       80    -0.5
//ins  strt     dur      octave   dB    pan
i 2    45.2555  1        8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    45.2555  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    45.438   0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    45.6204   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    45.6204  1        8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    45.6204  0.25  7.91667  55.0  0.6
i 4    45.8029  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    45.9854   1.5   9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    45.9854  1        8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    45.9854  0.25  7.66667  55.0  0.6
i 4    46.1679  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    46.3504  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    46.3504  0.75  7.58333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    46.5328  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    46.7153  1        9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    46.7153  1        7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    46.8978  0.25  7.58333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    47.0803   0.25  9.25     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    47.0803  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    47.2628   0.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    47.2628  0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    47.4453   1.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    47.4453  0.5      8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    47.4453  0.25  7.25     55.0  0.6
i 4    47.6277  0.25  6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    47.8102  0.5      8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    47.8102  0.25  7.08333  55.0  0.6
i 4    47.9927  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    48.1752  1.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    48.1752  0.5   7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    48.3577   0.25  8.91667  55.0  -0.5
i 1    48.5401   0.25  9.08333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    48.5401  0.5   7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    48.7226   0.25  9.25     55.0  -0.5
i 1    48.9051   1.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    48.9051  1     7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    49.0876  0.25     8.5      55.0  0.4
i 2    49.2701  0.25     8.66667  55.0  0.4
i 2    49.4526  0.25     8.83333  55.0  0.4
i 2    49.635   1.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    49.635   1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    49.635   0.25  6.91667  55.0  0.6
i 4    49.8175  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    50        0.25  9.5      55.0  -0.5
i 1    50        5     10.5     80    -0.5
//ins  strt     dur   octave   dB    pan
i 4    50       0.25  7.16667  55.0  0.6
i 4    50.1825  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    50.365    1     9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    50.365   1        7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    50.365   0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    50.5474  0.25     9        55.0  0.4
i 2    50.7299  0.25     8.91667  55.0  0.4
i 2    50.9124  0.25     8.83333  55.0  0.4
i 2    51.0949  1.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    51.0949  1        8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    51.4599   0.25  9.5      55.0  -0.5
i 1    51.8248   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    51.8248  1        8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    52.0073  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    52.1898   0.75  10.1667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    52.1898  0.25     8.91667  55.0  0.4
i 2    52.3723  0.25     8.83333  55.0  0.4
i 2    52.5547  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    52.5547  1        8.58333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    52.9197   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    52.9197  0.5      9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    53.1022   0.25  9.91667  55.0  -0.5
i 1    53.2847   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    53.2847  0.5      8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    53.2847  0.5      8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    53.4672   0.25  9.91667  55.0  -0.5
i 1    53.6496   0.25  9.83333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    53.6496  0.75     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    53.6496  0.5      8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    53.8321   0.25  10.0833  55.0  -0.5
i 1    54.0146   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    54.0146  1.25     8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    54.1971  0.25     9        55.0  0.4
i 2    54.3796  0.25     8.91667  55.0  0.4
i 2    54.562   0.25     8.83333  55.0  0.4
i 2    54.7445  1.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    54.927   0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    55        5     11       80    -0.5
i 1    55.1095   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    55.1095  0.25     8.16667  55.0  -0.2
i 3    55.292   0.25     8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    55.4745   0.5   9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    55.4745  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    55.4745  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    55.6569  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    55.6569  0.25     8.58333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    55.8394  0.75     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    55.8394  0.25     8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    56.0219   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    56.0219  0.25     8.41667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    56.2044   0.75  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    56.2044  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    56.2044  1     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    56.3869  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    56.3869  0.25     7.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    56.5693  0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    56.5693  0.25     7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    56.7518  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    56.7518  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    56.9343  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    56.9343  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    56.9343  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    57.1168  0.25     7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    57.2993   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    57.2993  0.75     8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    57.6642   0.75  9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    57.6642  1     8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    57.8467  0.25     8.58333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    58.0292  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    58.0292  0.25     8.5      55.0  -0.2
i 3    58.2117  0.25     8.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    58.3942  0.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    58.3942  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    58.3942  1     8.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    58.5766  0.25     8.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    58.7591   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    58.7591  0.5      9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    58.7591  0.25     8.66667  55.0  -0.2
i 3    58.9416  0.25     8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    59.1241   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    59.1241  0.75     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    59.1241  0.5      9.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    59.1241  0.5   8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    59.3066   0.25  9.5      55.0  -0.5
i 1    59.4891   0.5   9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    59.4891  1        8.41667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    59.4891  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    59.6715  0.25     9.16667  55.0  0.4
i 2    59.854   0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    59.854   1.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    60        5     11.5     80    -0.5
i 1    60.0365   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    60.0365  0.25     8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    60.219    0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    60.219   0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    60.219   0.25     8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    60.4015   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    60.4015  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    60.4015  0.25     8.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    60.5839   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    60.5839  1.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    60.5839  1.5      8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    60.7664  0.25  7.66667  55.0  0.6
i 4    60.9489  0.25  7.75     55.0  0.6
i 4    61.1314  0.25  7.91667  55.0  0.6
i 4    61.3139  1     8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    61.4964   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    61.4964  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    61.6788   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    61.6788  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    61.6788  0.5      8.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    61.8613   0.25  9.5      55.0  -0.5
i 1    62.0438   1     9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    62.0438  1.5      8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    62.2263  0.25     8.66667  55.0  0.4
i 2    62.4088  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    62.4088  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    62.5912  0.25     8.91667  55.0  0.4
i 2    62.7737  1        9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    62.7737  1     7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    62.9562   0.25  9.91667  55.0  -0.5
i 1    63.1387   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    63.1387  0.5      8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    63.3212   0.25  9.66667  55.0  -0.5
i 1    63.5036   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    63.5036  1.5      8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    63.6861  0.25     8.5      55.0  0.4
i 2    63.8686  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    63.8686  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    64.0511  0.25     8.75     55.0  0.4
i 2    64.2336  1        8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    64.2336  1     7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    64.4161   0.25  9.75     55.0  -0.5
i 1    64.5985   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    64.5985  0.5      8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    64.781    0.25  9.5      55.0  -0.5
i 1    64.9635   1     9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    64.9635  1.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    65        5     12       80    -0.5
//ins  strt     dur      octave   dB    pan
i 2    65.146   0.25     8.33333  55.0  0.4
i 2    65.3285  0.25     8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    65.3285  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    65.5109  0.25     8.66667  55.0  0.4
i 2    65.6934  1.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    65.6934  1.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    65.8759   0.25  9.66667  55.0  -0.5
i 1    66.0584   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    66.0584  0.5      8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    66.2409   0.25  9.33333  55.0  -0.5
i 1    66.4234   1     9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    66.4234  1.5      8        55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    66.6058  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    66.6058  0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    66.7883  0.25     8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    66.7883  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    66.9708  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    66.9708  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    67.1533  1.75     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    67.1533  0.75  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    67.3358   0.25  9.08333  55.0  -0.5
i 1    67.5182   0.25  9        55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    67.5182  1        7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    67.7007   0.25  9.25     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    67.7007  0.25  7.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    67.8832   0.25  9.08333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    67.8832  0.5   7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    68.0657   0.25  9.25     55.0  -0.5
i 1    68.2482   0.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    68.2482  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    68.2482  0.5   7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    68.4307  0.25     9.08333  55.0  0.4
i 2    68.6131  0.5      8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    68.6131  0.75  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    68.7956   0.25  9.25     55.0  -0.5
i 1    68.9781   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    68.9781  1.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    68.9781  1        7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    69.1606   0.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    69.1606  0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    69.3431   0.25  9.25     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    69.3431  0.5   7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    69.5255   0.25  9.33333  55.0  -0.5
i 1    69.708    0.75  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    69.708   0.5      7.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    69.708   0.5   7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    69.8905  0.25     9.25     55.0  0.4
i 2    70.073   0.5      9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    70.073   0.5      8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    70.073   0.75  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    70.2555   0.25  9.33333  55.0  -0.5
i 1    70.438    0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    70.438   1.25     9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    70.438   1.02083  8        55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    70.6204   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    70.6204  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    70.8029   0.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    70.8029  0.5   7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    70.9854   0.25  9.5      55.0  -0.5
i 1    71.1679   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    71.1679  0.5      8        55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    71.1679  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    71.3504  0.25     9.33333  55.0  0.4
i 2    71.5328  1.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    71.5328  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    71.5328  0.75  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    71.7153   0.25  9.5      55.0  -0.5
i 1    71.8978   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    71.8978  0.5      8.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    72.0803   0.25  9.66667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    72.0803  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    72.2628   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    72.2628  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    72.2628  0.5   7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    72.4453   0.25  9.66667  55.0  -0.5
i 1    72.6277   0.75  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    72.6277  0.25     9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    72.6277  0.75     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    72.6277  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    72.8102  0.25     9.08333  55.0  0.4
i 2    72.9927  0.5      9.25     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    72.9927  1     8        55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    73.1752  0.25     8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    73.3577   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    73.3577  0.5      9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    73.3577  0.25     8.25     55.0  -0.2
i 3    73.5401  0.25     8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    73.7226  0.5      9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    73.7226  0.25     8.33333  55.0  -0.2
i 3    73.9051  0.25     8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    74.0876   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    74.0876  0.75     9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    74.0876  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    74.0876  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    74.2701  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    74.4526   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    74.4526  0.75     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    74.4526  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    74.635   0.25     9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    74.8175   0.75  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    74.8175  0.5      9.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    74.8175  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    75       0.25     8.25     55.0  -0.2
i 3    75.1825  1        8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    75.1825  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    75.365   0.25     9.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    75.5474   0.25  10       55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    75.5474  0.25     9.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    75.5474  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    75.7299  0.5      9.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    75.9124   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    75.9124  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    75.9124  1     7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    76.0949  0.25     9.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    76.2774   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    76.2774  0.25     9.33333  55.0  0.4
i 2    76.4599  0.25     9.25     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    76.6423   0.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    76.6423  1        9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    76.8248  0.25     8.5      55.0  -0.2
i 3    77.0073  0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    77.0073  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    77.1898  0.25     8.16667  55.0  -0.2
i 3    77.3723  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    77.3723  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    77.5547  0.25     9.16667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    77.7372   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    77.7372  0.25     9.08333  55.0  0.4
i 2    77.9197  0.25     8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    78.1022   1     9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    78.1022  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    78.2847  0.25     8.16667  55.0  -0.2
i 3    78.4672  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    78.4672  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    78.6496  0.25     7.91667  55.0  -0.2
i 3    78.8321  1        7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    78.8321  1     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    79.0146  0.25     9.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    79.1971   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    79.1971  0.25     9.75     55.0  0.4
i 2    79.3796  0.25     9.66667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    79.562    1     9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    79.562   1        9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    79.7445  0.25     8.91667  55.0  -0.2
i 3    79.927   0.25     8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    79.927   0.5   8.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    80.1095  0.25     8.66667  55.0  -0.2
i 3    80.292   1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    80.292   1     8.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    80.4745  0.25     9.58333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    80.6569   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    80.6569  0.25     9.5      55.0  0.4
i 2    80.8394  0.25     9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    81.0219   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    81.0219  1        9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    81.2044  0.25     8.58333  55.0  -0.2
i 3    81.3869  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    81.3869  0.5   8.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    81.5693  0.25     8.33333  55.0  -0.2
i 3    81.7518  0.5      8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    81.7518  1     7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    81.9343   0.25  10.3333  55.0  -0.5
i 1    82.1168   0.25  10.1667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    82.1168  0.5      8.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    82.2993   0.25  10.0833  55.0  -0.5
i 1    82.4818   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    82.4818  1        8.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    82.6642   0.25  9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    82.6642  0.25  8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    82.8467   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    82.8467  0.5      9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    82.8467  0.25  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    83.0292   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    83.0292  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    83.2117   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    83.2117  1.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    83.2117  1     7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    83.3942  0.25     8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    83.5766   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    83.5766  0.25     8.16667  55.0  -0.2
i 3    83.7591  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    83.9416   1.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    83.9416  2        7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    84.1241  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    84.1241  0.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    84.3066  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    84.3066  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    84.4891  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    84.4891  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    84.6715  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    84.6715  1     7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    84.854   0.25     9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    85.0365   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    85.0365  0.25     9.16667  55.0  0.4
i 2    85.219   0.25     9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    85.4015   1     9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    85.4015  0.25     8.91667  55.0  0.4
i 2    85.5839  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    85.5839  0.25     8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    85.7664  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    85.7664  0.25     8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    85.9489  0.25     9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    85.9489  0.25     8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    86.1314  0.5      9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    86.1314  1        8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    86.3139   0.25  10.0833  55.0  -0.5
i 1    86.4964   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    86.4964  0.5      8.66667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    86.6788   0.25  9.75     55.0  -0.5
i 1    86.8613   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    86.8613  1.5      8.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    87.0438   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    87.0438  0.25     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    87.2263   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    87.2263  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    87.4088   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    87.4088  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    87.5912   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    87.5912  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    87.5912  1     7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    87.7737   0.25  9.75     55.0  -0.5
i 1    87.9562   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    87.9562  0.5      9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    87.9562  0.5      8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    88.1387   0.25  9.58333  55.0  -0.5
i 1    88.3212   1     9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    88.3212  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    88.3212  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    88.3212  1     7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    88.5036  0.25     9.41667  55.0  0.4
i 2    88.6861  0.25     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    88.6861  0.5      8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    88.8686  0.25     9.25     55.0  0.4
i 2    89.0511  1.25     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    89.0511  1.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    89.0511  1     7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    89.2336   0.25  9.75     55.0  -0.5
i 1    89.4161   0.25  9.66667  55.0  -0.5
i 1    89.5985   0.25  9.58333  55.0  -0.5
i 1    89.781    1.25  9.66667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    89.781   1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    89.9635  0.25     9.41667  55.0  0.4
i 2    90.146   0.25     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    90.146   0.5      8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    90.3285  0.25     9.25     55.0  0.4
i 2    90.5109  1.75     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    90.5109  1.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    90.5109  1     8.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    90.6934   0.25  9.91667  55.0  -0.5
i 1    90.8759   0.25  9.83333  55.0  -0.5
i 1    91.0584   0.25  9.66667  55.0  -0.5
i 1    91.2409   0.25  9.83333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    91.2409  0.5   8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    91.4234   0.25  9.91667  55.0  -0.5
i 1    91.6058   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    91.6058  0.5      8.58333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    91.6058  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    91.7883  0.5      9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    91.9708   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    91.9708  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    91.9708  1.25  7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    92.1533  0.25     9.16667  55.0  0.4
i 2    92.3358  0.25     9.08333  55.0  0.4
i 2    92.5182  0.25     8.91667  55.0  0.4
i 2    92.7007  1.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    92.8832  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    93.0657   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    93.0657  0.25  7.66667  55.0  0.6
i 4    93.2482  0.25  7.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    93.4307   1     9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    93.4307  1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    93.4307  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    93.6131  0.25     9        55.0  0.4
i 2    93.7956  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    93.7956  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    93.9781  0.25     8.83333  55.0  0.4
i 2    94.1606  1.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    94.1606  1        7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    94.1606  1     7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    94.3431   0.25  9.58333  55.0  -0.5
i 1    94.5255   0.25  9.5      55.0  -0.5
i 1    94.708    0.25  9.41667  55.0  -0.5
i 1    94.8905   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    94.8905  1        8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    95.073   0.25     9        55.0  0.4
i 2    95.2555  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    95.2555  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    95.438   0.25     8.83333  55.0  0.4
i 2    95.6204  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    95.6204  1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    95.6204  1     7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    95.8029   0.25  9.58333  55.0  -0.5
i 1    95.9854   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    95.9854  0.75     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    96.1679   0.25  9.41667  55.0  -0.5
i 1    96.3504   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    96.3504  1        8.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    96.5328  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    96.5328  0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    96.7153  0.25     9        55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    96.7153  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    96.8978  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    96.8978  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    97.0803  1.5      9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    97.0803  0.5      8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    97.0803  0.25  7        55.0  0.6
i 4    97.2628  0.25  6.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    97.4453  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    97.4453  0.25  6.83333  55.0  0.6
i 4    97.6277  0.25  7        55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    97.8102  1.25     8.41667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    97.8102  0.25  7.08333  55.0  0.6
i 4    97.9927  0.25  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    98.1752  0.5      9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    98.1752  0.25  7.91667  55.0  0.6
i 4    98.3577  0.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    98.5401  0.5      8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    98.5401  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    98.7226  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    98.7226  0.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    98.9051  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    98.9051  0.25     8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    98.9051  0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    99.0876  0.25     8.41667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    99.0876  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    99.2701  1.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    99.2701  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    99.2701  0.25  7.75     55.0  0.6
i 4    99.4526  0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    99.635   0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    99.635   0.25  7.75     55.0  0.6
i 4    99.8175  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    100      1.5      8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    100      0.25  7.5      55.0  0.6
i 4    100.182  0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    100.365  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    100.365  0.25  7.16667  55.0  0.6
i 4    100.547  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    100.73   1.5      9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    100.73   0.25  6.91667  55.0  0.6
i 4    100.912  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    101.095  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    101.095  0.25  7.16667  55.0  0.6
i 4    101.277  0.25  6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    101.46   1.5      8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    101.46   0.25  7.33333  55.0  0.6
i 4    101.642  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    101.825  0.5      8.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    101.825  0.25  7.66667  55.0  0.6
i 4    102.007  0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    102.19   1.5      9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    102.19   0.25  7.75     55.0  0.6
i 4    102.372  0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    102.555  0.5      8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    102.555  0.25  8.08333  55.0  0.6
i 4    102.737  0.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    102.92   1.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    102.92   0.25  8.16667  55.0  0.6
i 4    103.102  0.25  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    103.285  0.5      9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    103.285  0.25  7.91667  55.0  0.6
i 4    103.467  0.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    103.65   1.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    103.65   0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    103.832  0.25     8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    103.832  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    104.015  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    104.015  0.25  7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    104.197  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    104.197  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    104.38   1.25     8.41667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    104.38   0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    104.562  0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    104.562  0.25  6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    104.745  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    104.745  0.25  6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    104.927  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    104.927  0.25  6.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    105.109  1        9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    105.109  0.5   6.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    105.292  0.25     8.58333  55.0  -0.2
i 3    105.474  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    105.474  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    105.657  0.25     8.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    105.839  1        8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    105.839  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    105.839  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    106.022  0.25     8.91667  55.0  -0.2
i 3    106.204  0.25     8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    106.204  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    106.387  0.25     8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    106.569  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    106.569  0.25     8.5      55.0  -0.2
i 3    106.752  0.25     8.58333  55.0  -0.2
i 3    106.934  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    106.934  0.5   7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    107.117  0.25     8.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    107.299  1        9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    107.299  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    107.299  0.5   6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    107.482  0.25     8.91667  55.0  -0.2
i 3    107.664  0.25     8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    107.664  0.5   6.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    107.847  0.25     8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    108.029  1        9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    108.029  0.25     8.58333  55.0  -0.2
i 3    108.212  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    108.212  0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    108.394  0.25     8.58333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    108.394  0.25  7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    108.577  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    108.577  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    108.759  0.5      9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    108.759  0.25     8.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    108.759  0.25  7.58333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    108.942  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    108.942  0.25  7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    109.124  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    109.124  0.25     8.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    109.124  0.25  7.58333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    109.307  0.25     8.58333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    109.307  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    109.489  1.25     9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    109.489  0.25     8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    109.489  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    109.672  0.25     8.33333  55.0  -0.2
i 3    109.854  0.25     8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    109.854  0.5   6.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    110.036  0.25     8.33333  55.0  -0.2
i 3    110.219  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    110.219  0.5   7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    110.401  0.25     8.66667  55.0  0.4
i 2    110.584  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    110.584  0.5      8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    110.584  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    110.766  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    110.949   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    110.949  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    110.949  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    110.949  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    111.131  0.25     9.16667  55.0  0.4
i 2    111.314  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    111.314  0.5      8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    111.496  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    111.679   0.75  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    111.679  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    111.679  0.5      8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    111.861  0.25     9.5      55.0  0.4
i 2    112.044  0.25     9.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    112.044  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    112.226  0.25     9.25     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    112.409   0.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    112.409  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    112.409  1     7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    112.591  0.25     9.16667  55.0  0.4
i 2    112.774  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    112.774  0.5      8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    112.956  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    113.139   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    113.139  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    113.139  0.5      8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    113.321  0.25     9.5      55.0  0.4
i 2    113.504  0.25     9.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    113.504  1        8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    113.504  0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    113.686  0.25     9.25     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    113.869   0.75  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    113.869  0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    113.869  0.5   7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    114.051  0.25     9.83333  55.0  0.4
i 2    114.234  0.25     9.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    114.234  0.5      8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    114.234  0.5   7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    114.416  0.25     9.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    114.599   0.25  9.83333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    114.599  0.25     9.41667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    114.599  0.5   7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    114.781  0.25     9.25     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    114.964   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    114.964  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    114.964  0.25     7.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    114.964  0.5   6.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    115.146  0.25     9.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    115.146  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    115.328   1     9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    115.328  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    115.328  1        8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    115.511  0.25     8.91667  55.0  0.4
i 2    115.693  0.25     8.83333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    115.693  0.5   7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    115.876  0.25     8.91667  55.0  0.4
i 2    116.058  0.5      9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    116.058  0.5   7.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    116.241   0.25  9.25     55.0  -0.5
i 1    116.423   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    116.423  0.5      8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    116.423  0.75     8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    116.423  1     8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    116.606   0.25  9.58333  55.0  -0.5
i 1    116.788   1     9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    116.788  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    116.971  0.25     8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    117.153  0.5      9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    117.153  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    117.153  0.5   8        55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    117.336  0.25     8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    117.518  1.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    117.518  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    117.518  1.25  8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    117.701   0.25  9.75     55.0  -0.5
i 1    117.883   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    117.883  0.5      8.41667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    118.066   0.25  9.66667  55.0  -0.5
i 1    118.248   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    118.248  1.5      8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    118.431   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    118.431  0.25     9        55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    118.431  0.25  8.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    118.613   0.75  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    118.613  0.25     8.83333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    118.613  0.25  8.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    118.796  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    118.796  0.25  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    118.978  0.5      9        55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    118.978  0.5   8.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    119.161   0.25  9.66667  55.0  -0.5
i 1    119.343   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    119.343  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    119.343  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    119.343  0.5   8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    119.526   0.25  9.5      55.0  -0.5
i 1    119.708   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    119.708  0.5      9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    119.708  0.5      8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    119.708  0.5   8        55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    119.891   0.25  9.5      55.0  -0.5
i 1    120.073   0.5   9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    120.073  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    120.073  0.5      8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    120.073  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    120.255  0.25     9        55.0  0.4
i 2    120.438  1.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    120.438  0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    120.438  0.5   7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    120.62    0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    120.62   0.25     8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    120.803   0.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    120.803  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    120.803  1     7.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    120.985   0.25  9.33333  55.0  -0.5
i 1    121.168   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    121.168  0.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    121.35    0.25  9.33333  55.0  -0.5
i 1    121.533   0.75  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    121.533  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    121.533  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    121.533  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    121.715  0.25     8.83333  55.0  0.4
i 2    121.898  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    121.898  0.5      8.58333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    122.08    0.25  9.33333  55.0  -0.5
i 1    122.263   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    122.263  0.75     8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    122.263  1     8        55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    122.445   0.25  9.25     55.0  -0.5
i 1    122.628   2.75  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    122.81   0.25     8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    122.993  0.75     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    122.993  0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    122.993  0.75  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    123.175  0.25     8.5      55.0  -0.2
i 3    123.358  1.25     8.58333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    123.54   0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    123.54   0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    123.723  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    123.723  0.25  7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    123.905  0.25     8.83333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    123.905  0.25  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    124.088  0.5      8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    124.088  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    124.27   1.25     8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    124.453  0.25     8.75     55.0  0.4
i 2    124.635  0.25     9        55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    124.818   0.75  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    124.818  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    124.818  1     6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    125      0.25     8.75     55.0  0.4
i 2    125.182  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    125.182  0.75     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    125.365  0.25     8.5      55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    125.547   1     9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    125.547  0.5      8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    125.547  1     7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    125.73   0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    125.912  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    125.912  0.25     8.08333  55.0  -0.2
i 3    126.095  0.25     8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    126.277  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    126.277  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    126.46   0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    126.642   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    126.642  0.75     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    126.642  0.25  7.5      55.0  0.6
i 4    126.825  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    127.007   1     9.08333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    127.007  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    127.19   0.25     8.91667  55.0  0.4
i 2    127.372  0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    127.372  0.5      8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    127.555  0.25     8.66667  55.0  0.4
i 2    127.737  0.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    127.737  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    127.92   0.25  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    128.102   0.25  10.0833  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    128.102  0.25  7.75     55.0  0.6
i 4    128.285  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    128.467   1     9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    128.467  1     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    128.65   0.25     8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    128.832  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    128.832  0.25     8.25     55.0  -0.2
i 3    129.015  0.25     8.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    129.197  0.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    129.197  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    129.38   0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    129.562   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    129.562  0.75     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    129.562  0.25  7.66667  55.0  0.6
i 4    129.745  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    129.927   1     9.25     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    129.927  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    130.109  0.25     9.08333  55.0  0.4
i 2    130.292  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    130.292  0.5      8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    130.474  0.25     8.83333  55.0  0.4
i 2    130.657  1        8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    130.657  1        8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    130.839  0.25  8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    131.022   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    131.022  0.25  7.91667  55.0  0.6
i 4    131.204  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    131.387   3.25  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    131.387  1     7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    131.569  0.25     8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    131.752  0.5      9.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    131.752  0.25     8.41667  55.0  -0.2
i 3    131.934  0.25     8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    132.117  0.5      9.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    132.117  0.5      8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    132.299  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    132.482  0.75     9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    132.482  0.5      9.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    132.482  0.25  7.75     55.0  0.6
i 4    132.664  0.25  7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    132.847  0.25     8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    132.847  1     8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    133.029  0.25     9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    133.029  0.25     8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    133.212  0.25     9.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    133.212  0.5      8.66667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    133.394  0.25     9.5      55.0  0.4
i 2    133.577  1        9.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    133.577  1        8.41667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    133.759   0.25  9.91667  55.0  -0.5
i 1    133.942   0.25  9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    133.942  0.5   8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    134.124   0.25  9.66667  55.0  -0.5
i 1    134.307   1     9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    134.307  1     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    134.489  0.25     9.66667  55.0  0.4
i 2    134.672  0.25     9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    134.672  0.5      8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    134.854  0.25     9.41667  55.0  0.4
i 2    135.036  1        9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    135.036  1        7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    135.219   0.25  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    135.219  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    135.401   0.25  10.0833  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    135.401  0.25  7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    135.584   0.25  10.1667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    135.584  0.25  7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    135.766   0.25  10.3333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    135.766  0.5   7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    135.949   0.25  9.75     55.0  -0.5
i 1    136.131   0.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    136.131  0.5      8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    136.314   0.25  9.5      55.0  -0.5
i 1    136.496   1.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    136.496  0.5      8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    136.679  0.25     9.16667  55.0  0.4
i 2    136.861  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    136.861  0.5      8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    136.861  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    137.044  0.25     8.91667  55.0  0.4
i 2    137.226  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    137.226  1     7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    137.409  0.25     9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    137.591   0.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    137.591  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    137.591  0.5      7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    137.774  0.25     9.08333  55.0  0.4
i 2    137.956  0.5      9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    137.956  1        7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    138.139   0.25  9.66667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    138.139  0.25  7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    138.321   0.25  9.83333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    138.321  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    138.504   0.25  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    138.504  0.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    138.686   0.25  10.0833  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    138.686  0.5   6.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    138.869   0.25  9.5      55.0  -0.5
i 1    139.051   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    139.051  0.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    139.234   0.25  9.16667  55.0  -0.5
i 1    139.416   1     9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    139.416  0.5      7.83333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    139.599  0.25     8.91667  55.0  0.4
i 2    139.781  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    139.781  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    139.781  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    139.964  0.25     8.66667  55.0  0.4
i 2    140.146  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    140.146  0.5   6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    140.328   0.25  9.16667  55.0  -0.5
i 1    140.511   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    140.511  0.25     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    140.511  0.5   7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    140.693   0.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    140.693  0.25     7.83333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    140.876   1.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    140.876  1.25     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    140.876  0.5   7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    141.058  0.25     8.91667  55.0  0.4
i 2    141.241  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    141.241  0.5   6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    141.423  0.25     9.16667  55.0  0.4
i 2    141.606  0.5      8.58333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    141.606  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    141.788  0.25     7.83333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    141.971   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    141.971  0.25     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    141.971  0.5   7.58333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    142.153   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    142.153  0.25     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    142.336   1.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    142.336  1.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    142.336  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    142.518  0.25     9.08333  55.0  0.4
i 2    142.701  0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    142.701  0.5   7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    142.883  0.25     9.33333  55.0  0.4
i 2    143.066  0.5      8.83333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    143.066  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    143.248  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    143.431   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    143.431  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    143.431  0.5   7.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    143.613   0.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    143.613  0.25     8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    143.796   1.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    143.796  1.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    143.796  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    143.978  0.25     9.16667  55.0  0.4
i 2    144.161  0.25     9.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    144.161  0.5   7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    144.343  0.25     9        55.0  0.4
i 2    144.526  0.5      8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    144.526  0.5   7.58333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    144.708  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    144.891   0.25  9.58333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    144.891  0.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    144.891  0.5   7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    145.073   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    145.073  0.25     8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    145.255   1.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    145.255  1.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    145.255  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    145.438  0.25     9.08333  55.0  0.4
i 2    145.62   0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    145.62   0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    145.803  0.25     8.91667  55.0  0.4
i 2    145.985  0.5      9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    145.985  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    146.168  0.25     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    146.35    0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    146.35   0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    146.35   0.5   8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    146.533   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    146.533  0.25     8.58333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    146.715   1     10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    146.715  0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    146.715  0.5   7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    146.898  0.25     8.33333  55.0  -0.2
i 3    147.08   0.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    147.08   0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    147.263  0.25     8.08333  55.0  -0.2
i 3    147.445  0.75     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    147.445  0.5   7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    147.628   0.25  9.5      55.0  -0.5
i 1    147.81    0.75  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    147.81   0.5   7.58333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    147.993  0.25     8.33333  55.0  -0.2
i 3    148.175  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    148.175  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    148.358  0.25     9.58333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    148.54    0.25  9.83333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    148.54   0.25     9.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    148.54   0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    148.723  0.25     9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    148.905   0.5   9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    148.905  0.5      9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    148.905  0.25     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    148.905  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    149.088  0.25     8.58333  55.0  -0.2
i 3    149.27   0.25     8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    149.27   0.5   8.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    149.453  0.25     8.33333  55.0  -0.2
i 3    149.635  1        8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    149.635  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    149.818  0.25     9.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    150       0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    150      0.25     9.16667  55.0  0.4
i 2    150.182  0.25     9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    150.365   1     9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    150.365  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    150.547  0.25     8.33333  55.0  -0.2
i 3    150.73   0.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    150.73   0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    150.912  0.25     8.08333  55.0  -0.2
i 3    151.095  1        7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    151.095  1     7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    151.277   0.25  9.75     55.0  -0.5
i 1    151.46    0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    151.46   0.5      8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    151.642   0.25  9.5      55.0  -0.5
i 1    151.825   1     9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    151.825  1.02083  8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    152.007  0.25     8.5      55.0  -0.2
i 3    152.19   0.25     8.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    152.19   0.5   8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    152.372  0.25     8.16667  55.0  -0.2
i 3    152.555  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    152.555  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    152.737  0.25     9.16667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    152.92    0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    152.92   0.25     9.08333  55.0  0.4
i 2    153.102  0.25     8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    153.285   1     9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    153.285  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    153.467  0.25     8.16667  55.0  -0.2
i 3    153.65   0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    153.65   0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    153.832  0.25     7.91667  55.0  -0.2
i 3    154.015  1        7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    154.015  1.5   7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    154.197   0.25  9.91667  55.0  -0.5
i 1    154.38    0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    154.38   0.5      9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    154.562   0.25  9.66667  55.0  -0.5
i 1    154.745   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    154.745  1.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    154.745  1        8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    154.927   0.25  9.58333  55.0  -0.5
i 1    155.109   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    155.109  1     7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    155.292   0.25  9.41667  55.0  -0.5
i 1    155.474   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    155.474  1        7.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    155.657  0.25     8.91667  55.0  0.4
i 2    155.839  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    155.839  1     7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    156.022  0.25     8.66667  55.0  0.4
i 2    156.204  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    156.204  1        7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    156.387   0.25  9.58333  55.0  -0.5
i 1    156.569   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    156.569  0.75     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    156.569  1     7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    156.752   0.25  9.41667  55.0  -0.5
i 1    156.934   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    156.934  1        8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    157.117  0.25     8.91667  55.0  0.4
i 2    157.299  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    157.299  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    157.482  0.25     8.66667  55.0  0.4
i 2    157.664  0.5      8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    157.664  1        8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    157.847   0.25  9.58333  55.0  -0.5
i 1    158.029   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    158.029  0.5      8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    158.029  0.75  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    158.212   0.25  9.41667  55.0  -0.5
i 1    158.394   0.75  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    158.394  0.25     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    158.394  0.5      8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    158.577  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    158.577  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    158.759  0.25     9.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    158.759  0.5      7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    158.942   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    158.942  0.25     9.41667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    158.942  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    159.124   0.5   9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    159.124  0.5      9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    159.124  1.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    159.124  1.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    159.489   0.5   10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    159.489  0.5      9.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    159.854   0.5   9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    159.854  0.5      9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    160.036  0.25     7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    160.036  0.25  7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    160.219  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    160.219  0.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    160.219  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    160.401  0.25     7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    160.401  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    160.584   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    160.584  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    160.584  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    160.584  1.25  7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    160.766  0.25     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    160.949   0.75  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    160.949  0.25     8.08333  55.0  -0.2
i 3    161.131  0.25     8        55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    161.314  1        8.33333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    161.314  1.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    161.496  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    161.679   0.75  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    161.679  0.25  7.66667  55.0  0.6
i 4    161.861  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    162.044  1        8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    162.044  1.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    162.226  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    162.409   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    162.409  0.25     7.91667  55.0  -0.2
i 3    162.591  0.25     7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    162.774  1        9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    162.774  0.5      7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    162.956  0.5   7.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    163.139   0.75  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    163.139  0.75     7.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    163.321  0.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    163.504  1        9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    163.504  2.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    163.686  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    163.869   0.75  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    163.869  0.25     7.5      55.0  -0.2
i 3    164.051  0.25     7.41667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    164.234  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    164.234  0.25     7.5      55.0  -0.2
i 3    164.416  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    164.599   0.75  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    164.599  0.5      8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    164.599  0.25     7.75     55.0  -0.2
i 3    164.781  0.25     7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    164.964  1.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    164.964  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    165.146  0.25  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    165.328   0.5   9.41667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    165.328  0.25  8.08333  55.0  0.6
i 4    165.511  0.25  8.16667  55.0  0.6
i 4    165.693  0.25  8.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    165.876   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    165.876  0.25     8.41667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    165.876  0.25  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    166.058   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    166.058  0.25     8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    166.058  0.25  7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    166.241   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    166.241  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    166.241  0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    166.423   0.75  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    166.423  0.5      8.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    166.423  1     7.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    166.606  0.25     8.33333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    166.788  0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    166.788  0.25     8.5      55.0  -0.2
i 3    166.971  0.25     8.58333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    167.153  1        8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    167.153  0.25     8.5      55.0  -0.2
i 3    167.336  0.25     8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    167.518   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    167.518  0.25     8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    167.518  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    167.701  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    167.883   0.75  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    167.883  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    167.883  0.5   6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    168.066  0.25     8.83333  55.0  0.4
i 2    168.248  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    168.248  0.5      8.5      55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    168.431  0.25     9.08333  55.0  0.4
i 2    168.613  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    168.613  1.25     8.16667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    168.796  0.25     8.75     55.0  0.4
i 2    168.978  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    168.978  0.5   7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    169.161  0.25     8.5      55.0  0.4
i 2    169.343  0.5      8.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    169.343  1     7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    169.526   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    169.526  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    169.708   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    169.708  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    169.891   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    169.891  0.25     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    170.073   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    170.073  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    170.255   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    170.255  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    170.438   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    170.438  0.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    170.438  0.5   7.33333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    170.62    0.25  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    170.62   0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    170.803   2.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    170.803  2.25     7.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    170.803  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    170.985  0.25     8.66667  55.0  0.4
i 2    171.168  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    171.168  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    171.35   0.25     8.91667  55.0  0.4
i 2    171.533  0.25     8.75     55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    171.533  0.5   7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    171.715  0.25     8.58333  55.0  0.4
i 2    171.898  0.25     8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    171.898  0.5   6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    172.08   0.25     8.41667  55.0  0.4
i 2    172.263  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    172.263  1.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    172.445  0.25     7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    172.628   0.25  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    172.628  0.25     7.66667  55.0  -0.2
i 3    172.81   0.25     7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    172.993   1.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    172.993  0.5      7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    173.175  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    173.358  0.5      8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    173.358  1        7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    173.358  0.25  6.91667  55.0  0.6
i 4    173.54   0.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    173.723  0.5      8.33333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    173.723  0.25  7.08333  55.0  0.6
i 4    173.905  0.25  7.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    174.088   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    174.088  0.25     7.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    174.088  0.75  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    174.27   0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    174.453   1.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    174.453  0.5      7.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    174.635  0.25  7.25     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    174.818  0.5      8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    174.818  1        8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    174.818  0.25  7.08333  55.0  0.6
i 4    175      0.25  7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    175.182  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    175.182  0.25  7.25     55.0  0.6
i 4    175.365  0.25  7.41667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    175.547   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    175.547  0.25     8        55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    175.547  0.75  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    175.73   0.25     7.83333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    175.912   1.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    175.912  0.5      8        55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    176.095  0.25  7.41667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    176.277  0.5      9        55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    176.277  1        8.25     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    176.277  0.25  7.25     55.0  0.6
i 4    176.46   0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    176.642  0.5      8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    176.642  0.25  7.41667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    176.825   0.25  9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    176.825  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    177.007   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    177.007  0.5      8.16667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    177.007  0.75  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    177.19    0.25  9.5      55.0  -0.5
i 1    177.372   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    177.372  1.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    177.555   0.25  10.1667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    177.555  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    177.737   0.25  10.0833  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    177.737  0.25  7.41667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    177.92    0.25  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    177.92   0.25  7.66667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    178.102   2.5   9.75     55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    178.102  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    178.285  0.25     9.5      55.0  0.4
i 2    178.467  0.25     9.41667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    178.467  0.5      7.91667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    178.467  0.5   7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    178.65   0.25     9.66667  55.0  0.4
i 2    178.832  0.25     9.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    178.832  0.5      8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    178.832  0.5   7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    179.015  0.25     9.33333  55.0  0.4
i 2    179.197  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    179.197  1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    179.197  0.5   7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    179.38   0.25     9.08333  55.0  0.4
i 2    179.562  0.25     9.16667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    179.562  1     7.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    179.745  0.25     9.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    179.927   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    179.927  0.75     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    179.927  0.5      8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    180.109   0.25  9.5      55.0  -0.5
i 1    180.292   1.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    180.292  0.5      7.91667  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    180.474  0.25     9.08333  55.0  0.4
i 2    180.657  0.25     9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    180.657  0.5      7.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    180.657  0.5   7.33333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    180.839  0.25     8.91667  55.0  0.4
i 2    181.022  0.25     9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    181.022  1     7.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    181.204  0.25     8.91667  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    181.387   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    181.387  0.75     8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    181.387  0.5      8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    181.569   0.25  9.41667  55.0  -0.5
i 1    181.752   1.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    181.752  0.5      7.75     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    181.934  0.25     8.91667  55.0  0.4
i 2    182.117  0.25     9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    182.117  0.5      7.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    182.117  0.5   6.75     55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    182.299  0.25     8.75     55.0  0.4
i 2    182.482  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    182.482  1.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    182.664  0.25     8.75     55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    182.847   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    182.847  0.75     8.58333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    182.847  0.5      7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    183.029   0.25  9.25     55.0  -0.5
i 1    183.212   2.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    183.212  0.5      7.58333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    183.394  0.25     8.83333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    183.394  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    183.577  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    183.577  0.5      7.33333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    183.577  0.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    183.759  0.25     8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    183.759  0.25  6.91667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    183.942  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    183.942  1.25     7.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    183.942  0.25  7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    184.124  0.25     8.91667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    184.124  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    184.307  0.5      9.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    184.307  0.25  6.91667  55.0  0.6
i 4    184.489  0.25  6.83333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    184.672  0.5      8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    184.672  1.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    184.854   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    184.854  0.25     7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    185.036   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    185.036  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    185.219   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    185.219  0.25     7.83333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    185.401   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    185.401  0.5      7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    185.584   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    185.584  0.25  6.83333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    185.766   0.25  9.58333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    185.766  0.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    185.949   0.25  9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    185.949  0.25  7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    186.131   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    186.131  0.25  7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    186.314   0.25  9.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    186.314  0.25  6.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    186.496   0.25  9.5      55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    186.496  0.25  7.16667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    186.679   0.5   9.33333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    186.679  0.25  7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    186.861  1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    186.861  2.25  7.91667  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    187.044   0.25  9.16667  55.0  -0.5
i 1    187.226   0.25  9.33333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    187.226  0.5      8.08333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    187.409   0.25  9.58333  55.0  -0.5
i 1    187.591   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    187.591  0.5      8.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    187.591  1        7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    187.774   0.25  9.33333  55.0  -0.5
i 1    187.956   0.25  9.16667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    187.956  0.5      8.33333  55.0  0.4
//ins  strt      dur   octave   dB    pan
i 1    188.139   0.25  9.08333  55.0  -0.5
i 1    188.321   0.25  8.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    188.321  1        8.5      55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    188.321  1        8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    188.504   0.25  8.83333  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    188.504  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    188.686   0.5   8.91667  55.0  -0.5
//ins  strt     dur   octave   dB    pan
i 4    188.686  0.25  7.33333  55.0  0.6
i 4    188.869  0.25  7.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    189.051  1        8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    189.051  0.25  7.16667  55.0  0.6
i 4    189.234  0.25  7.5      55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    189.416   0.25  9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    189.416  0.5      8.08333  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    189.416  0.25  6.91667  55.0  0.6
i 4    189.599  0.25  6.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    189.781   0.75  9        55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    189.781  1        8.25     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    189.781  1        8.75     55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    189.781  0.25  6.66667  55.0  0.6
i 4    189.964  0.25  7.66667  55.0  0.6
i 4    190.146  0.25  7.5      55.0  0.6
i 4    190.328  0.25  7.25     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    190.511   0.5   9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    190.511  0.5      8.66667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    190.511  0.25  7.33333  55.0  0.6
i 4    190.693  0.25  7.66667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    190.876  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    190.876  0.5      8.5      55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    190.876  0.25  7.08333  55.0  0.6
i 4    191.058  0.25  7        55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    191.241  1.25     8.41667  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    191.241  0.25  7.08333  55.0  0.6
i 4    191.423  0.25  8.08333  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 2    191.606  0.5      8.66667  55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    191.606  0.25  7.91667  55.0  0.6
i 4    191.788  0.25  7.66667  55.0  0.6
i 4    191.971  2     7.75     55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    192.153   0.25  10.0833  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    192.153  0.25     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    192.336   0.25  9.91667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    192.336  0.25     8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    192.518   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    192.518  0.25     8.41667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    192.701   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    192.701  1        9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    192.701  0.5      8.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    192.883   0.25  10.0833  55.0  -0.5
i 1    193.066   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    193.066  0.75     8.08333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    193.248   0.25  9.41667  55.0  -0.5
i 1    193.431   1     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    193.431  1        8.5      55.0  0.4
//ins  strt     dur   octave   dB    pan
i 4    193.431  1     7.16667  55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    193.613  0.25     8.16667  55.0  -0.2
i 3    193.796  0.25     8.08333  55.0  -0.2
i 3    193.978  0.25     8        55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    194.161  1        8.75     55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    194.161  0.25     8.08333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    194.161  2     7.08333  55.0  0.6
//ins  strt      dur   octave   dB    pan
i 1    194.343   0.25  9.75     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    194.343  0.25     7.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    194.526   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    194.526  0.25     7.41667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    194.708   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    194.708  0.25     7.5      55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    194.891   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    194.891  1        9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    194.891  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    195.073   0.25  9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    195.073  0.25     7.75     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    195.255   0.25  9.25     55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    195.255  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    195.438   0.25  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    195.438  0.25     7.66667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    195.62    0.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    195.62   1        9.16667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    195.62   0.25     7.83333  55.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    195.62   8     7.5      55.0  0.6
//ins  strt     dur      octave   dB    pan
i 3    195.803  0.25     8.08333  55.0  -0.2
i 3    195.985  0.75     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    196.168   0.25  9.41667  55.0  -0.5
i 1    196.35    0.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    196.35   0.5      9.08333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    196.533  0.25     7.83333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    196.715  0.5      8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    196.715  0.75     8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    196.898   0.25  9.41667  55.0  -0.5
i 1    197.08    0.5   9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    197.08   1.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    197.263  0.25     8.08333  55.0  -0.2
i 3    197.445  1        8.33333  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    197.628   0.25  9.58333  55.0  -0.5
i 1    197.81    0.5   9.08333  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    197.993  0.25     8.5      55.0  0.4
i 2    198.175  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    198.175  0.25     8.25     55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    198.358  0.25     8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    198.358  0.25     8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    198.54   1.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    198.54   0.5      8.25     55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    198.723   0.25  9.5      55.0  -0.5
i 1    198.905   0.25  9.66667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 3    198.905  1        8.16667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    199.088   0.25  9.91667  55.0  -0.5
i 1    199.27    0.75  9.41667  55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    199.453  0.25     8.83333  55.0  0.4
i 2    199.635  0.25     8.91667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    199.635  0.25     8.08333  55.0  -0.2
//ins  strt     dur      octave   dB    pan
i 2    199.818  0.25     8.66667  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    199.818  0.25     7.91667  55.0  -0.2
//ins  strt      dur   octave   dB    pan
i 1    200       2     9.5      55.0  -0.5
//ins  strt     dur      octave   dB    pan
i 2    200      2        8.83333  55.0  0.4
//ins  strt     dur      octave   dB    pan
i 3    200      2        8.08333  55.0  -0.2
i 3    200      7.75     3.83333  25.0  -0.2
i 3    200      7.75     3.83333  25.0  -0.2
//ins  strt     dur   octave   dB    pan
i 4    200      2     7.5      30.0  0.6
</CsScore>
</CsoundSynthesizer>
