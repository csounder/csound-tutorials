<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3405-modern.csd: Henon
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 513, 10, 1)  // SINE
Cosine@global:i = ftgen(4, 0, 513, 9, 1, 1, 90)  // COSINE, FOR GBUZZ

instr 6                                             // shimmer
  i1:i = cpsoct(p4 - 2)
  k1:k = linseg:k(0, p3 / 2, p5, p3 / 2, 0)         // env
  k2:k = randi:k(2, 25)
  k3:k = oscil:k(0.03, 4 + k2, 1)                   // rand trem
  a1:a = gbuzz(0.33 + k3, i1, p6, 1, 50, 4)
  k4:k = randi:k(1.2, 15)
  k5:k = oscil:k(0.03, 4 + k2, 1)                   // rand trem
  a2:a = gbuzz(0.33 + k5, i1 + (i1 * 0.02), p6, 1, 50, 4)
  k6:k = randi:k(1.5, 20)
  k7:k = oscil:k(0.03, 4 + k2, 1)                   // rand trem
  a3:a = gbuzz(0.33 + k7, i1 - (i1 * 0.021), p6, 1, 50, 4)
  a4:a = (a1 + a2 + a3) * k1
  left:a = a4 * p7
  right:a = a4 * (1 - p7)
  outch 1, left, 2, right
endin

instr 7                                             // finger cymbals
  // finger cymbals when high f, lower pitches interesting too
  i1:i = cpsoct(p4)
  k1:k = expseg:k(0.0001, 0.05, p5, p3 - 0.05, 0.0001) // env
  k2:k = linseg:k(1.69, 0.1, 1.75, p3 - 0.1, 1.69)  // power to partials
  a1:a = foscil(k1, i1, 1, 2.01, k2, 1)
  left:a = a1 * p6
  right:a = a1 * (1 - p6)
  outch 1, left, 2, right
endin

instr 10, 11, 12, 13, 14, 15                        // simple marimba
  i1:i = cpsoct(p4)
  i2:i = log(i1) / 10.0 - p6
  k1:k = expseg:k(0.0001, 0.03, p5, p3 - 0.03, 0.001) // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2)     // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)                      // filt
  a3:a = reson(a2, 1500, 100, 1)                    // filt
  a4:a = reson(a3, 2500, 150, 1)                    // filt
  a5:a = reson(a4, 3500, 150, 1)                    // filt
  a6:a = balance(a5, a1)
  left:a = a6 * i2
  right:a = a6 * (1 - i2)
  outch 1, left, 2, right
endin
</CsInstruments>
<CsScore>
//ins  strt      dur      pitch  amp     pan
i 7    0.272699  2.90126  9.67   0.2222  0.37
//ins  strt      dur      pitch  amp     bias
i 10   0.272699  5.44205  7.7    0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   0.272699  5.44205  10.1   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    0.450468  2.96697  9.74   0.2222  0.37
i 7    0.694452  2.88374  9.77   0.2222  0.37
i 7    0.855538  2.82845  9.79   0.2222  0.37
i 7    0.961556  2.81679  9.6    0.2222  0.37
i 7    1.05612   2.84079  9.63   0.2222  0.37
//ins  strt     dur      pitch  amp     bias
i 12   1.09045  5.43864  6.74   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   1.09045  5.43864  10.28  0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    1.17493   2.91231  9.68   0.2222  0.37
//ins  strt      dur      pitch  amp     bias
i 10   2.99656   5.43068  8.53   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   3.26864   5.42955  10.09  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   3.81261  5.42727  7.01   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   4.08452  5.42614  10.54  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   4.62815  5.42386  5.19   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   5.44318   5.42045  9.24   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   5.44318  1.89974  5.92   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   5.44318  1.89974  9.03   0.2539  0.15
i 15   5.44318  5.42045  7.27   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   5.71474   5.41932  8.59   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   5.98625  5.41818  10.1   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   6.80043  5.41477  6.99   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   6.80043  5.41477  10.53  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   7.8852   5.41023  5.21   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   8.69818   5.40682  7.34   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   8.69818   5.40682  9.28   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   8.96906  5.40568  8.54   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   9.23989  5.40455  10.16  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   10.052   5.40114  6.81   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   10.052   5.40114  10.38  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   10.8636   5.39773  5.64   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   11.4044   5.39545  8.44   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   11.4044  5.39545  9.16   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   11.6747  5.39432  9.07   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   11.945   5.39318  9.44   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   12.4853  5.39091  8.75   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   12.7554   5.38977  9.99   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   13.2954   5.3875   7.37   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   13.2954  5.3875   10.72  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   14.105   5.38409  4.68   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    14.6444   3.0871   11.31  0.2222  0.62
i 7    15.0386   3.04258  11.13  0.2222  0.62
//ins  strt     dur      pitch  amp     bias
i 14   15.1836  5.37955  5.67   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    15.389    3.04847  11.15  0.2222  0.62
i 7    15.4769   3.10821  11.19  0.2222  0.62
//ins  strt     dur      pitch  amp     bias
i 15   15.7226  5.37727  6.8    0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    15.894    3.17921  11.26  0.2222  0.62
//ins  strt      dur      pitch  amp     bias
i 10   15.992    5.37614  9.01   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    16.1138   3.09698  11.3   0.2222  0.62
//ins  strt      dur      pitch  amp     bias
i 11   16.2614   5.375    8.82   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    16.521    3.0455   11.13  0.2222  0.62
//ins  strt     dur      pitch  amp     bias
i 12   16.5307  5.37386  9.76   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   17.0691  5.37159  7.95   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   17.0691  5.37159  10.68  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   17.8762  5.36818  4.99   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    18.4141   2.86313  9.82   0.2222  0.21
i 7    18.5918   2.92844  9.89   0.2222  0.21
i 7    18.8353   2.84314  9.93   0.2222  0.21
i 7    18.9939   2.80042  9.75   0.2222  0.21
i 7    19.11     2.82054  9.78   0.2222  0.21
//ins  strt      dur      pitch  amp     bias
i 10   19.2204   5.3625   6.72   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   19.2204   5.3625   8.72   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   19.2204  5.3625   9.19   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    19.2465   2.90173  9.85   0.2222  0.21
i 7    19.4646   2.89801  9.91   0.2222  0.21
//ins  strt     dur      pitch  amp     bias
i 13   19.4891  5.36136  9.11   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   19.7577  5.36023  9.39   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   20.2947  5.35795  8.85   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   20.5632   5.35682  9.83   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   21.0999   5.35455  7.8    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   21.0999  5.35455  10.73  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   21.9045  5.35114  4.76   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    22.4407   3.12623  9.98   0.2222  0.51
//ins  strt     dur      pitch  amp     bias
i 14   22.7086  5.34773  5.96   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    22.8906   3.16681  10.02  0.2222  0.51
//ins  strt      dur      pitch  amp     bias
i 10   23.2444   5.34545  9.54   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   23.2444   5.34545  8.04   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   23.2444  5.34545  7.46   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    23.3824   3.25079  10.09  0.2222  0.51
//ins  strt     dur      pitch  amp     bias
i 12   23.78    5.34318  10.58  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    23.9588   3.18655  10.14  0.2222  0.51
i 7    24.4724   3.1212   10.16  0.2222  0.51
//ins  strt     dur      pitch  amp     bias
i 13   24.5829  5.33977  5.35   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    24.9216   3.11128  9.98   0.2222  0.51
//ins  strt     dur      pitch  amp     bias
i 14   25.1179  5.3375   7.74   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   25.1179  5.3375   9.39   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    25.3621   3.15366  10.02  0.2222  0.51
//ins  strt      dur      pitch  amp     bias
i 10   25.6527   5.33523  8.44   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   25.92     5.33409  10.29  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   26.4544  5.33182  6.41   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   26.7216  5.33068  9.91   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   27.2557  5.32841  6.87   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   27.5226  5.32727  10.36  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   28.3232   5.32386  5.72   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   28.8566   5.32159  8.62   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   29.1232  5.32045  9.01   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   29.3897  5.31932  9.37   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   29.9227  5.31705  8.87   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   30.1891  5.31591  9.81   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   30.7217   5.31364  7.86   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   30.7217   5.31364  10.72  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   31.7862  5.30909  4.84   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    32.3182   3.02635  11.33  0.2222  0.47
//ins  strt     dur      pitch  amp     bias
i 13   32.3182  5.30682  6.22   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   32.5841  5.30568  7.97   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   32.5841  5.30568  9.62   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    32.6891   2.95596  11.35  0.2222  0.47
i 7    32.9902   2.93324  11.16  0.2222  0.47
//ins  strt      dur      pitch  amp     bias
i 10   33.1157   5.30341  8.04   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   33.1157   5.30341  10.61  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    33.2692   2.94689  11.18  0.2222  0.47
i 7    33.5623   3.00529  11.22  0.2222  0.47
//ins  strt     dur      pitch  amp     bias
i 12   33.9126  5.3      5.27   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    33.915    3.08047  11.29  0.2222  0.47
i 7    34.0781   3.00299  11.33  0.2222  0.47
//ins  strt     dur      pitch  amp     bias
i 13   34.7091  5.29659  7.53   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   34.7091  5.29659  9.35   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   35.2397   5.29432  10.27  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   35.2397  5.29432  8.45   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   36.0353   5.29091  6.48   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   36.3004  5.28977  10.01  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   36.8304  5.2875   6.63   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   36.8304  5.2875   10.12  0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 15   37.8897  5.28295  6.35   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   38.1544   5.28182  9.76   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   38.6836   5.27955  7.21   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   38.6836  5.27955  10.58  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   39.477   5.27614  5.12   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   40.2699  5.27273  7.08   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   40.2699  5.27273  9.1    0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   40.5341   5.27159  8.77   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   40.7982   5.27045  9.85   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   41.3263  5.26818  7.73   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   41.3263  5.26818  10.74  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   41.5902  5.26705  4.7    0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    42.6454   3.05423  9.6    0.2222  0.2
//ins  strt     dur      pitch  amp     bias
i 15   42.9091  5.26136  5.77   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    43.0665   3.07579  9.62   0.2222  0.2
//ins  strt      dur      pitch  amp     bias
i 10   43.4363   5.25909  7.03   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   43.4363   5.25909  9.26   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    43.51     3.14485  9.67   0.2222  0.2
//ins  strt     dur      pitch  amp     bias
i 12   43.6997  5.25795  8.49   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   43.6997  5.25795  10.21  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    44.024    3.19528  9.74   0.2222  0.2
//ins  strt     dur      pitch  amp     bias
i 14   44.4899  5.25455  6.67   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   44.4899  5.25455  10.24  0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    44.5894   3.10819  9.77   0.2222  0.2
i 7    45.069    3.06549  9.59   0.2222  0.2
//ins  strt      dur      pitch  amp     bias
i 10   45.2795   5.25114  6.04   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    45.5066   3.07515  9.62   0.2222  0.2
//ins  strt      dur      pitch  amp     bias
i 11   46.0686   5.24773  9.25   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   46.3316  5.24659  8.2    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   46.3316  5.24659  10.42  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   47.12    5.24318  5.94   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   47.6453  5.24091  9.1    0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   47.9079   5.23977  8.42   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   47.9079   5.23977  10.22  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   48.6953  5.23636  6.62   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   48.9577  5.23523  10.18  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   49.7444  5.23182  6.2    0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   50.0066   5.23068  7.69   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   50.0066  5.23068  9.53   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   50.5307   5.22841  10.65  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   51.3164  5.225    5.02   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   52.1016  5.22159  6.8    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   52.3632  5.22045  8.83   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   52.6247  5.21932  9.09   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   52.8862   5.21818  9.31   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   53.4091   5.21591  9      0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   53.6704  5.21477  9.6    0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   54.1929  5.2125   8.39   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   54.1929  5.2125   10.4   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   54.9763  5.20909  6.07   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 10   55.4982   5.20682  9.35   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   55.7591   5.20568  8.02   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   56.0199  5.20455  10.54  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   56.802   5.20114  5.5    0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   57.3232  5.19886  8.12   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   57.3232  5.19886  9.34   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   57.8441   5.19659  8.66   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   58.1044   5.19545  10.05  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   58.625   5.19318  7.17   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   58.625   5.19318  10.64  0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   59.4054  5.18977  4.89   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    59.6655   2.93256  10.71  0.2222  0.42
i 7    60.0016   2.84616  10.75  0.2222  0.42
//ins  strt     dur      pitch  amp     bias
i 15   60.1853  5.18636  6.38   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    60.2519   2.81056  10.57  0.2222  0.42
//ins  strt      dur      pitch  amp     bias
i 10   60.4452   5.18523  8.24   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   60.4452   5.18523  9.53   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    60.467    2.83908  10.61  0.2222  0.42
i 7    60.7112   2.9235   10.68  0.2222  0.42
//ins  strt     dur      pitch  amp     bias
i 12   60.9647  5.18295  8.3    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   60.9647  5.18295  10.44  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    61.0406   2.88408  10.73  0.2222  0.42
i 7    61.3309   2.81163  10.76  0.2222  0.42
//ins  strt     dur      pitch  amp     bias
i 14   61.7436  5.17955  5.9    0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   62.2626  5.17727  9.04   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   62.522    5.17614  8.51   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   62.7814   5.175    10.12  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   63.5591  5.17159  6.93   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   63.5591  5.17159  10.48  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   64.3363  5.16818  5.35   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   64.8541   5.16591  9.4    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   64.8541  5.16591  7.72   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   65.3717   5.16364  8.43   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   65.3717  5.16364  10.3   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   66.1477  5.16023  6.38   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   66.4062  5.15909  9.86   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   66.9232  5.15682  6.97   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   67.1816   5.15568  10.44  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   67.6982   5.15341  5.5    0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 12   68.2145  5.15114  8.1    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   68.2145  5.15114  9.35   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   68.7307  5.14886  8.64   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   68.9886  5.14773  10.08  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   69.5044   5.14545  7.07   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   69.5044   5.14545  10.58  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   70.2777  5.14205  5.07   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 13   71.0505  5.13864  6.92   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   71.0505  5.13864  8.96   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   71.3079  5.1375   8.94   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   71.5653   5.13636  9.58   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   72.08     5.13409  8.42   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   72.08    5.13409  10.36  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   72.8516  5.13068  6.18   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   73.1086  5.12955  9.56   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   73.6226   5.12727  10.65  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   73.6226  5.12727  7.63   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   74.3932   5.12386  4.99   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    74.9066   2.67733  9.67   0.2222  0.46
i 7    75.0205   2.76207  9.74   0.2222  0.46
//ins  strt     dur      pitch  amp     bias
i 12   75.1632  5.12045  6.69   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    75.2196   2.72294  9.79   0.2222  0.46
i 7    75.38     2.6491   9.81   0.2222  0.46
//ins  strt     dur      pitch  amp     bias
i 13   75.4197  5.11932  8.69   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    75.4667   2.62357  9.62   0.2222  0.46
i 7    75.528    2.63367  9.64   0.2222  0.46
i 7    75.5996   2.68622  9.68   0.2222  0.46
//ins  strt     dur      pitch  amp     bias
i 14   75.6762  5.11818  9.22   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   75.9327  5.11705  9.04   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   76.1891   5.11591  9.51   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   76.7017   5.11364  8.59   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   76.9579  5.1125   10.18  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   77.7262  5.10909  6.79   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   77.9822  5.10795  10.36  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   78.7499  5.10455  5.7    0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   79.2614   5.10227  8.56   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   79.517    5.10114  9.07   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   79.7726  5.1      9.26   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   80.0282  5.09886  9.09   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   80.5391  5.09659  9.45   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   80.7944  5.09545  8.73   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   81.0497   5.09432  10     0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   81.5602   5.09205  7.33   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   81.5602  5.09205  10.71  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   82.3255  5.08864  4.71   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    82.8353   2.90303  11.37  0.2222  0.04
//ins  strt     dur      pitch  amp     bias
i 14   83.0902  5.08523  5.78   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    83.1931   2.83807  11.39  0.2222  0.04
i 7    83.4869   2.81345  11.4   0.2222  0.04
//ins  strt     dur      pitch  amp     bias
i 15   83.5997  5.08295  7.06   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    83.7564   2.81203  11.21  0.2222  0.04
//ins  strt      dur      pitch  amp     bias
i 10   83.8544   5.08182  9.28   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   83.8544   5.08182  8.44   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   83.8544  5.08182  10.25  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    84.025    2.83321  11.23  0.2222  0.04
i 7    84.3155   2.89292  11.27  0.2222  0.04
//ins  strt     dur      pitch  amp     bias
i 13   84.6182  5.07841  6.53   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    84.6668   2.96639  11.34  0.2222  0.04
//ins  strt     dur      pitch  amp     bias
i 14   84.8726  5.07727  10.06  0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   85.3814  5.075    6.5    0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   85.6357   5.07386  9.97   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   86.1441   5.07159  6.75   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   86.3982  5.07045  10.25  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   87.1602  5.06705  6.02   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   87.4141  5.06591  9.23   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 15   87.9217  5.06364  8.24   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   88.1754   5.0625   10.39  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   88.6827   5.06023  6.05   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   89.1897  5.05795  9.32   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   89.6966  5.05568  8.08   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   89.6966  5.05568  10.5   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   90.4564  5.05227  5.63   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   90.9626   5.05     8.45   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   90.9626   5.05     9.15   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   91.2157  5.04886  9.09   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   91.4686  5.04773  9.4    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   91.9744  5.04545  8.83   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   92.2272  5.04432  9.87   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   92.7327   5.04205  7.69   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   92.7327   5.04205  10.75  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   93.4905  5.03864  4.66   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    93.9953   2.89415  10.43  0.2222  0.86
//ins  strt     dur      pitch  amp     bias
i 13   94.2477  5.03523  5.64   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    94.3693   2.8723   10.24  0.2222  0.86
i 7    94.7222   2.8719   10.25  0.2222  0.86
//ins  strt     dur      pitch  amp     bias
i 14   94.7522  5.03295  6.72   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   95.0044  5.03182  8.92   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    95.0755   2.89337  10.27  0.2222  0.86
//ins  strt      dur      pitch  amp     bias
i 10   95.2566   5.03068  8.94   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    95.4512   2.95324  10.31  0.2222  0.86
//ins  strt      dur      pitch  amp     bias
i 11   95.5086   5.02955  9.57   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    95.8876   3.02521  10.38  0.2222  0.86
//ins  strt     dur      pitch  amp     bias
i 12   96.0126  5.02727  8.43   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   96.0126  5.02727  10.35  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    96.3972   2.94571  10.42  0.2222  0.86
//ins  strt     dur      pitch  amp     bias
i 14   96.7682  5.02386  6.22   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   97.0199  5.02273  9.62   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   97.5232   5.02045  7.51   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   97.5232   5.02045  10.65  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   98.2777  5.01705  4.95   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    98.7804   2.8983   9.53   0.2222  0.05
//ins  strt     dur      pitch  amp     bias
i 13   99.0317  5.01364  6.58   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    99.1694   2.90581  9.54   0.2222  0.05
//ins  strt     dur      pitch  amp     bias
i 14   99.2829  5.0125   8.54   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   99.5341  5.01136  9.35   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    99.5667   2.94634  9.57   0.2222  0.05
i 7    100.006   3.02904  9.63   0.2222  0.05
//ins  strt      dur      pitch  amp     bias
i 10   100.036   5.00913  8.77   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   100.287   5.00803  9.93   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    100.528   3.00334  9.69   0.2222  0.05
//ins  strt     dur      pitch  amp     bias
i 12   100.789  5.0059   7.52   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   100.789  5.0059   10.75  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    101.027   2.9242   9.71   0.2222  0.05
//ins  strt     dur      pitch  amp     bias
i 14   101.04   5.00487  4.62   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    101.447   2.88533  9.72   0.2222  0.05
i 7    102.043   3.34087  15.45  0.2222  0.07
//ins  strt     dur      pitch  amp     bias
i 15   102.293  4.99994  5.48   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   102.794   4.99809  6.3    0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    102.882   3.29617  15.43  0.2222  0.07
//ins  strt      dur      pitch  amp     bias
i 11   103.044   4.99719  8.29   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   103.044  4.99719  9.48   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   103.545  4.99545  8.43   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   103.545  4.99545  10.32  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    103.679   3.21212  15.37  0.2222  0.07
//ins  strt     dur      pitch  amp     bias
i 15   104.295  4.99298  6.31   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    104.393   3.21358  15.31  0.2222  0.07
//ins  strt      dur      pitch  amp     bias
i 10   104.545   4.99219  9.76   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   105.045   4.99063  7.21   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   105.045  4.99063  10.58  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    105.109   3.29344  15.28  0.2222  0.07
//ins  strt     dur      pitch  amp     bias
i 13   105.795  4.98828  5.12   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    105.907   3.33392  15.28  0.2222  0.07
//ins  strt     dur      pitch  amp     bias
i 14   106.544  4.98594  7.1    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   106.544  4.98594  9.11   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    106.746   2.856    15.28  0.2222  0.07
//ins  strt      dur      pitch  amp     bias
i 10   106.794   4.98516  8.75   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   107.044   4.98438  9.88   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   107.543  4.98281  7.65   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   107.543  4.98281  10.75  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   108.291  4.98047  4.65   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    108.79    2.60741  9.4    0.2222  0.32
i 7    108.906   2.69185  9.46   0.2222  0.32
//ins  strt     dur      pitch  amp     bias
i 15   109.039  4.97812  5.59   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    109.107   2.64845  9.51   0.2222  0.32
i 7    109.265   2.57279  9.53   0.2222  0.32
i 7    109.347   3.02623  9.53   0.2222  0.32
//ins  strt      dur      pitch  amp     bias
i 10   109.538   4.97656  6.59   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   109.787   4.97578  8.76   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    109.883   2.98094  9.51   0.2222  0.32
//ins  strt     dur      pitch  amp     bias
i 12   110.036  4.975    9.12   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   110.285  4.97422  9.24   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    110.375   2.90419  9.46   0.2222  0.32
//ins  strt     dur      pitch  amp     bias
i 14   110.534  4.97344  9.14   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   110.783  4.97266  9.36   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   111.281   4.97109  8.93   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   111.53    4.97031  9.71   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 12   112.028  4.96875  8.11   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   112.028  4.96875  10.61  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   112.774  4.96641  5.3    0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   113.52    4.96406  9.37   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   113.52   4.96406  7.6    0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   114.017   4.9625   8.44   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   114.017  4.9625   10.28  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   114.763  4.96016  6.43   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   115.011  4.95937  9.93   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   115.508  4.95781  6.82   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   115.756   4.95703  10.32  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   116.5     4.95469  5.83   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 12   116.997  4.95312  8.85   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   117.245  4.95234  8.76   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   117.493  4.95156  9.79   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   117.989   4.95     10.71  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   117.989  4.95     7.87   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   118.236   4.94922  4.87   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    118.732   2.98902  13.26  0.2222  0.42
i 7    119.246   3.03847  13.25  0.2222  0.42
//ins  strt     dur      pitch  amp     bias
i 12   119.475  4.94531  6.34   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 13   119.723  4.94453  8.17   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   119.97   4.94375  9.56   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   120.218   4.94297  10.5   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   120.218  4.94297  8.21   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    120.306   3.06186  13.25  0.2222  0.42
i 7    120.895   2.59169  13.26  0.2222  0.42
//ins  strt      dur      pitch  amp     bias
i 11   120.96    4.94062  5.66   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    121.015   2.6399   13.29  0.2222  0.42
i 7    121.182   2.72408  13.35  0.2222  0.42
i 7    121.435   2.69129  13.4   0.2222  0.42
//ins  strt     dur      pitch  amp     bias
i 12   121.455  4.93906  8.52   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 13   121.702  4.93828  9.09   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   121.95   4.9375   9.22   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   122.197  4.93672  9.18   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   122.444   4.93594  9.28   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   122.691   4.93516  9.08   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   122.939  4.93438  9.46   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   123.433  4.93281  8.71   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   123.68   4.93203  10.04  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   124.174   4.93047  10.67  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   124.174  4.93047  7.22   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   124.914   4.92813  4.82   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    125.408   2.80341  9.78   0.2222  0.57
//ins  strt     dur      pitch  amp     bias
i 12   125.654  4.92578  6.16   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    125.746   3.25184  9.76   0.2222  0.57
//ins  strt     dur      pitch  amp     bias
i 13   125.901  4.925    7.84   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   125.901  4.925    9.62   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   125.901  4.925    7.98   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   126.394   4.92344  10.63  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    126.535   3.17589  9.72   0.2222  0.57
//ins  strt      dur      pitch  amp     bias
i 11   127.134   4.92109  5.17   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    127.248   3.12721  9.65   0.2222  0.57
//ins  strt     dur      pitch  amp     bias
i 12   127.873  4.91875  7.26   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   127.873  4.91875  9.23   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    127.914   3.21019  9.62   0.2222  0.57
//ins  strt     dur      pitch  amp     bias
i 14   128.119  4.91797  8.6    0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   128.365  4.91719  10.08  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    128.664   3.25949  9.61   0.2222  0.57
//ins  strt      dur      pitch  amp     bias
i 10   128.858   4.91562  7.06   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   128.858   4.91562  10.58  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    129.465   3.28212  9.61   0.2222  0.57
//ins  strt     dur      pitch  amp     bias
i 12   129.596  4.91328  5.08   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   130.334  4.91094  6.97   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   130.334  4.91094  9.01   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   130.58   4.91016  8.88   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 10   130.826   4.90938  9.67   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   131.318   4.90781  8.18   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   131.318  4.90781  10.56  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   132.3    4.90469  5.49   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   132.546  4.90391  8.11   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   132.546  4.90391  9.34   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   133.037   4.90234  8.65   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   133.283   4.90156  10.06  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   133.774  4.9      7.13   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   133.774  4.9      10.62  0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   134.509  4.89766  4.95   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    135       2.53397  9.26   0.2222  0.32
i 7    135.084   2.61264  9.32   0.2222  0.32
//ins  strt     dur      pitch  amp     bias
i 15   135.245  4.89531  6.57   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    135.247   2.63023  9.38   0.2222  0.32
i 7    135.428   2.54672  9.41   0.2222  0.32
//ins  strt      dur      pitch  amp     bias
i 10   135.49    4.89453  8.53   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    135.525   2.50594  9.42   0.2222  0.32
i 7    135.582   2.49532  9.23   0.2222  0.32
i 7    135.629   2.5043   9.24   0.2222  0.32
//ins  strt      dur      pitch  amp     bias
i 11   135.735   4.89375  9.36   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   136.225  4.89219  8.74   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   136.47   4.89141  9.97   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   136.96   4.88984  7.41   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   136.96   4.88984  10.73  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   137.695   4.8875   4.65   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    138.184   2.66868  9.95   0.2222  0.26
i 7    138.408   2.66292  10     0.2222  0.26
//ins  strt      dur      pitch  amp     bias
i 11   138.429   4.88516  5.58   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    138.627   2.5822   10.03  0.2222  0.26
i 7    138.765   2.5446   10.04  0.2222  0.26
i 7    138.866   2.53198  9.84   0.2222  0.26
//ins  strt     dur      pitch  amp     bias
i 12   138.918  4.88359  6.57   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    138.954   2.53232  9.85   0.2222  0.26
i 7    139.043   2.54561  9.86   0.2222  0.26
//ins  strt     dur      pitch  amp     bias
i 13   139.163  4.88281  8.72   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   139.407  4.88203  9.15   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   139.652  4.88125  9.18   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   139.896   4.88047  9.25   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   140.14    4.87969  9.14   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   140.385  4.87891  9.36   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   140.873  4.87734  8.92   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   141.118  4.87656  9.73   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   141.606   4.875    10.64  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   141.606  4.875    8.05   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   142.338   4.87266  5.17   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   143.07   4.87031  7.24   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   143.07   4.87031  9.22   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   143.314  4.86953  8.62   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   143.558  4.86875  10.06  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   144.045   4.86719  7.12   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   144.045   4.86719  10.61  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   144.777  4.86484  4.98   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    145.264   2.65996  9.95   0.2222  0.1
i 7    145.49    2.6496   10.01  0.2222  0.1
//ins  strt     dur      pitch  amp     bias
i 13   145.507  4.8625   6.66   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    145.707   2.56925  10.04  0.2222  0.1
//ins  strt     dur      pitch  amp     bias
i 14   145.751  4.86172  8.66   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    145.844   2.52965  10.04  0.2222  0.1
i 7    145.941   2.9958   10.04  0.2222  0.1
//ins  strt     dur      pitch  amp     bias
i 15   145.994  4.86094  9.25   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   146.238   4.86016  8.98   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   146.481   4.85938  9.61   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    146.505   2.9738   10.03  0.2222  0.1
//ins  strt     dur      pitch  amp     bias
i 12   146.724  4.85859  8.36   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 13   146.968  4.85781  10.41  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    147.048   2.93025  10.01  0.2222  0.1
//ins  strt     dur      pitch  amp     bias
i 14   147.697  4.85547  6      0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   148.184  4.85391  9.23   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 10   148.427   4.85313  8.23   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   148.427   4.85313  10.4   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   149.156  4.85078  6.02   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 13   149.641  4.84922  9.25   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   149.884  4.84844  8.19   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   149.884  4.84844  10.43  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   150.612   4.84609  5.9    0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   151.098   4.84453  9.03   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   151.34   4.84375  8.53   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   151.583  4.84297  10.1   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   152.31   4.84062  6.98   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   152.31   4.84062  10.52  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   153.037   4.83828  5.25   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   153.764   4.83594  7.44   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   153.764  4.83594  9.32   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   154.249  4.83437  8.48   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   154.249  4.83437  10.23  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   154.975  4.83203  6.61   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   155.217   4.83125  10.16  0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   155.942   4.82891  6.24   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   156.184  4.82812  9.6    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   156.668  4.82656  7.56   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 14   156.668  4.82656  10.66  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   157.393  4.82422  4.95   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    157.876   2.93331  13.42  0.2222  0.19
//ins  strt      dur      pitch  amp     bias
i 10   158.117   4.82188  6.59   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   158.359   4.82109  8.56   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    158.397   3.01253  13.4   0.2222  0.19
//ins  strt     dur      pitch  amp     bias
i 12   158.6    4.82031  9.34   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    158.997   3.05298  13.39  0.2222  0.19
//ins  strt     dur      pitch  amp     bias
i 13   159.083  4.81875  8.79   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 14   159.324  4.81797  9.9    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   159.565  4.81719  7.61   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    159.64    2.59803  13.4   0.2222  0.19
//ins  strt      dur      pitch  amp     bias
i 10   159.807   4.81641  10.75  0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    159.828   2.63912  13.42  0.2222  0.19
i 7    160.058   2.7184   13.47  0.2222  0.19
i 7    160.367   2.73035  13.54  0.2222  0.19
//ins  strt      dur      pitch  amp     bias
i 11   160.53    4.81406  4.63   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   160.771  4.81328  5.51   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    161.012   2.76092  10.03  0.2222  0.43
i 7    161.366   2.7403   10.03  0.2222  0.43
i 7    161.699   3.20274  10.03  0.2222  0.43
//ins  strt     dur      pitch  amp     bias
i 13   161.735  4.81016  6.39   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   161.976  4.80937  8.45   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   161.976  4.80937  9.38   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   162.458   4.80781  8.67   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    162.496   3.16666  10.01  0.2222  0.43
//ins  strt      dur      pitch  amp     bias
i 11   162.698   4.80703  10.05  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   163.18   4.80547  7.17   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   163.18   4.80547  10.64  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    163.258   3.09107  9.96   0.2222  0.43
//ins  strt     dur      pitch  amp     bias
i 14   163.902  4.80312  4.89   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    163.945   3.05315  9.89   0.2222  0.43
i 7    164.383   2.84729  14.99  0.2222  0.18
i 7    164.596   3.13578  9.86   0.2222  0.43
//ins  strt     dur      pitch  amp     bias
i 15   164.623  4.80078  6.39   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    164.828   2.80852  14.96  0.2222  0.18
//ins  strt      dur      pitch  amp     bias
i 10   164.864   4.8      8.25   0.2603  0.15
//ins  strt      dur      pitch  amp     bias
i 11   164.864   4.8      9.53   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    165.235   2.72403  14.89  0.2222  0.18
//ins  strt     dur      pitch  amp     bias
i 12   165.344  4.79844  8.32   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   165.344  4.79844  10.42  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    165.558   2.7527   14.84  0.2222  0.18
i 7    165.911   2.82757  14.82  0.2222  0.18
//ins  strt     dur      pitch  amp     bias
i 14   166.065  4.79609  5.96   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    166.339   2.86102  14.81  0.2222  0.18
//ins  strt      dur      pitch  amp     bias
i 10   166.785   4.79375  8.36   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   166.785   4.79375  10.28  0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   166.785  4.79375  9.14   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    166.801   2.87474  14.81  0.2222  0.18
//ins  strt     dur      pitch  amp     bias
i 12   167.505  4.79141  6.42   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   167.745  4.79063  9.92   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   168.225  4.78906  6.84   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 15   168.465  4.78828  10.34  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   169.184   4.78594  5.79   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   169.664   4.78437  8.76   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   169.903  4.78359  8.87   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   170.143  4.78281  9.62   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   170.622  4.78125  8.31   0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 15   170.622  4.78125  10.46  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   171.34    4.77891  5.85   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   171.818   4.77734  8.92   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 12   172.058  4.77656  8.67   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   172.297  4.77578  9.91   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   172.775  4.77422  7.53   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 15   172.775  4.77422  10.75  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   173.492   4.77188  4.63   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    173.97    2.4236   9.1    0.2222  0.05
i 7    174.007   2.46647  9.13   0.2222  0.05
i 7    174.086   2.5498   9.2    0.2222  0.05
//ins  strt      dur      pitch  amp     bias
i 11   174.209   4.76953  5.52   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    174.249   2.52734  9.25   0.2222  0.05
i 7    174.39    2.44913  9.27   0.2222  0.05
i 7    174.453   2.4073   9.27   0.2222  0.05
i 7    174.474   2.85163  9.26   0.2222  0.05
//ins  strt     dur      pitch  amp     bias
i 12   174.687  4.76797  6.41   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   174.925  4.76719  8.47   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   174.925  4.76719  9.37   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   175.403  4.76562  8.71   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 10   175.642   4.76484  10     0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   176.119   4.76328  7.32   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   176.119  4.76328  10.7   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   176.834  4.76094  4.72   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    177.311   2.95384  14.33  0.2222  0.41
//ins  strt     dur      pitch  amp     bias
i 14   177.549  4.75859  5.82   0.2856  0.15
//ins  strt      dur      pitch  amp     pan
i 7    177.884   3.00927  14.28  0.2222  0.41
//ins  strt      dur      pitch  amp     bias
i 10   178.026   4.75703  9.36   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   178.026  4.75703  7.15   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   178.502   4.75547  8.32   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   178.502  4.75547  10.37  0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    178.514   3.07974  14.27  0.2222  0.41
i 7    179.215   2.64966  14.27  0.2222  0.41
//ins  strt     dur      pitch  amp     bias
i 13   179.217  4.75313  6.13   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   179.455  4.75234  9.45   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    179.487   2.7076   14.3   0.2222  0.41
i 7    179.817   2.79035  14.37  0.2222  0.41
//ins  strt      dur      pitch  amp     bias
i 10   179.931   4.75078  10.62  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   179.931  4.75078  7.83   0.2729  0.15
//ins  strt      dur      pitch  amp     pan
i 7    180.23    2.74017  14.41  0.2222  0.41
//ins  strt      dur      pitch  amp     bias
i 11   180.644   4.74844  5.18   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   181.357  4.74609  7.26   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 13   181.357  4.74609  9.23   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   181.595  4.74531  8.6    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   181.833  4.74453  10.09  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   182.07    4.74375  7.04   0.2856  0.15
//ins  strt      dur      pitch  amp     bias
i 11   182.308   4.74297  10.56  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   182.783  4.74141  5.12   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   183.732  4.73828  7.06   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 14   183.732  4.73828  9.09   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   183.97   4.7375   8.79   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   184.207   4.73672  9.83   0.2729  0.15
//ins  strt      dur      pitch  amp     bias
i 11   184.681   4.73516  7.79   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   184.681  4.73516  10.73  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   185.393  4.73281  4.76   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    185.867   3.12863  9.56   0.2222  0.78
//ins  strt     dur      pitch  amp     bias
i 14   186.104  4.73047  5.96   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   186.577   4.72891  9.54   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 15   186.577  4.72891  7.44   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    186.629   3.05301  9.52   0.2222  0.78
//ins  strt      dur      pitch  amp     bias
i 11   187.051   4.72734  8.05   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 12   187.051  4.72734  10.58  0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    187.317   2.99438  9.45   0.2222  0.78
//ins  strt     dur      pitch  amp     bias
i 13   187.761  4.725    5.37   0.2603  0.15
//ins  strt      dur      pitch  amp     pan
i 7    187.947   3.07499  9.42   0.2222  0.78
//ins  strt     dur      pitch  amp     bias
i 14   188.234  4.72344  7.8    0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 15   188.234  4.72344  9.4    0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    188.659   3.13411  9.41   0.2222  0.78
//ins  strt      dur      pitch  amp     bias
i 10   188.707   4.72188  8.45   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   189.18    4.72031  10.28  0.2729  0.15
//ins  strt     dur      pitch  amp     bias
i 12   189.18   4.72031  6.45   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    189.431   2.70877  9.43   0.2222  0.78
//ins  strt     dur      pitch  amp     bias
i 13   189.653  4.71875  9.96   0.2539  0.15
//ins  strt      dur      pitch  amp     pan
i 7    189.779   2.7817   9.47   0.2222  0.78
//ins  strt     dur      pitch  amp     bias
i 14   190.125  4.71719  6.75   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   190.362  4.71641  10.25  0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 10   191.07    4.71406  6.02   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   191.542   4.7125   9.22   0.2856  0.15
//ins  strt     dur      pitch  amp     bias
i 12   191.778  4.71172  8.25   0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 13   191.778  4.71172  10.38  0.2539  0.15
//ins  strt     dur      pitch  amp     bias
i 14   192.486  4.70937  6.08   0.2603  0.15
//ins  strt     dur      pitch  amp     bias
i 15   192.958  4.70781  9.38   0.2539  0.15
//ins  strt     dur      pitch  amp     partials  pan
i 6    193.429  7.05352  9.56   0.2856  10        0.5
//ins  strt      dur      pitch  amp     pan
i 7    193.429   4.70625  11.56  0.2222  0
//ins  strt      dur      pitch  amp     bias
i 10   193.429   4.70625  7.97   0.2539  0.15
//ins  strt      dur      pitch  amp     bias
i 11   193.429   4.70625  10.56  0.2729  0.15
</CsScore>
</CsoundSynthesizer>
