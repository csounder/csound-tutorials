<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3404-modern.csd: Prelude
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
DecayA@global:i   = ftgen(1, 0, 1024, 5, 1, 1024, .004)  // DECAY
DecayB@global:i   = ftgen(2, 0, 1024, 5, 1, 1024, .00012)  // STEEPER DECAY
Partials@global:i = ftgen(3, 0, 1024, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // INHARMONIC PARTIALS 10, 16, 22, 23
Sine@global:i     = ftgen(4, 0, 1024, 9, 1, 1, 0)  // SINE

gsnd@global:a init 0

instr 4, 5                        // the drum
  // the only difference between the two drums here is the base frequency
  if p1 == 5 igoto high
  i2:i = cpspch(p8)
  igoto common
high:
  i2 = cpspch(20)
common:
  i1:i = 1 / p3                   // once per duration - for envelopes
  i3:i = (p4 + p5)                // these three assignments balance the three
  i4:i = (p4 + p5) / 3            // branches of the drum instrument
  i5:i = (p4 + p5) / 2.1
  // branch 1 - noise
  a1:a = oscili:a(i3, i1, 2)      // generate steep exponential envelope
  a1 = randi:a(a1, p6 / 2)        // generate band of noise with freq. given by the score
  a1 = oscili:a(a1, 500, 4)       // use noise band for amp input - ring mod.
  // branch 2 - inharm
  a2:a = oscili:a(i4, i1, 2)      // steep envelope with lower amplitude than A1
  a2 = oscili:a(a2, i2 * 0.1, 3)  // generate inharmonic partials - 1,1.6,2.2,2.3
  // branch 3 - fund
  a3:a = oscili:a(i5, i1, 1)      // decay of F1 is less steep than F2
  a3 = oscili:a(a3, i2, 4)        // generates fundamental tone
  // global envelope to prevent clicking
  a4:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a5:a = a4 * (a1 + a2 + a3)
  a6:a = a5 * p7
  a7:a = a5 * (1 - p7)
  outch 1, a6, 2, a7
  // delay these signals to provide a little of the effect
  a8:a = delay1(a7 * p7)
  a9:a = delay1(a7 * (1 - p7))
  outch 1, a8, 2, a9
  gsnd = gsnd + a5 * 0.25
endin

instr 10                          // marimba
  // simple marimba
  i5:i = p5 + 800 / 32768 * 1.2
  i1:i = cpsoct(p4)
  i2:i = log(i1) / 10.0 - p6
  k1:k = expseg:k(0.0001, 0.03, i5, p3 - 0.03, 0.001) // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2) // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)    // filt
  a3:a = reson(a2, 1500, 100, 1)  // filt
  a4:a = reson(a3, 2500, 150, 1)  // filt
  a5:a = reson(a4, 3500, 150, 1)  // filt
  a6:a = balance(a5, a1)
  i6:i = p6
  ga7@global:a = a6 * i2
  ga8@global:a = a6 * (1 - i2)
  outch 1, ga7, 2, ga8
  gsnd = gsnd + a6 * 0.1
endin

instr 99                          // reverb
  sig:a = reverb(gsnd, p4)
  outch 1, sig, 2, sig
  gsnd = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.08  0.8   0.007324  0.3955  770    1          6
i 4    0.08  0.8   0.007324  0       1010   1          6
//ins  strt  dur   time
i 99   0.08  4.96  1
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.32  0.8   0.009048  0       674    0.941176   6.23529
i 4    0.32  0.8   0.009048  0.1831  1028   0.941176   6.23529
i 4    0.56  0.8   0.01077   0       592    0.882353   6.47059
i 4    0.56  0.8   0.01077   0       903    0.882353   6.47059
i 4    0.88  0.8   0.01307   0.249   853    0.803922   6.78431
//ins  strt  dur   pitch  accent  bias
i 10   0.88  1.2   7.7    0.3955  0.2
i 10   0.88  1.2   10.1   0       0.2
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.96  0.8   0.01364   0       1009   0.784314   6.86275
i 4    1.12  0.8   0.01479   0       701    0.745098   7.01961
//ins  strt  dur   pitch  accent  bias
i 10   1.12  1.2   6.74   0       0.188235
i 10   1.12  1.2   10.28  0.1831  0.188235
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.2   0.8   0.01537   0       1054   0.72549    7.09804
i 4    1.36  0.8   0.01652   0.1831  519    0.686275   7.2549
//ins  strt  dur   pitch  accent  bias
i 10   1.36  1.2   5.92   0       0.176471
i 10   1.36  1.2   9.03   0       0.176471
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.44  0.8   0.01709   0       727    0.666667   7.33333
i 4    1.6   0.8   0.01824   0.3955  924    0.627451   7.4902
i 4    1.68  0.8   0.01881   0       859    0.607843   7.56863
//ins  strt  dur   pitch  accent  bias
i 10   1.68  1.2   8.53   0.249   0.160784
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.76  0.8   0.01939   0       1010   0.588235   7.64706
//ins  strt  dur   pitch  accent  bias
i 10   1.76  1.2   10.09  0       0.156863
i 10   1.92  1.2   7.01   0       0.14902
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2     0.8   0.02111   0.1831  699    0.529412   7.88235
i 4    2     0.8   0.02111   0       1053   0.529412   7.88235
//ins  strt  dur   pitch  accent  bias
i 10   2     1.2   10.54  0       0.145098
i 10   2.16  1.2   5.19   0.1831  0.137255
i 10   2.24  1.2   7.27   0       0.133333
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.32  0.8   0.02341   0       521    0.45098    8.19608
//ins  strt  dur   pitch  accent  bias
i 10   2.4   1.2   9.24   0.3955  0.12549
i 10   2.48  1.2   8.59   0       0.121569
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.56  0.8   0.02513   0.249   734    0.392157   8.43137
i 4    2.56  0.8   0.02513   0       928    0.392157   8.43137
//ins  strt  dur   pitch  accent  bias
i 10   2.56  1.2   10.1   0       0.117647
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.64  0.8   0.02571   0       854    0.372549   8.5098
i 4    2.72  0.8   0.02628   0       1016   0.352941   8.58824
//ins  strt  dur   pitch  accent  bias
i 10   2.8   1.2   6.99   0.1831  0.105882
i 10   2.8   1.2   10.53  0       0.105882
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.96  0.8   0.028     0.1831  681    0.294118   8.82353
i 4    2.96  0.8   0.028     0       1038   0.294118   8.82353
//ins  strt  dur   pitch  accent  bias
i 10   3.12  1.2   5.21   0       0.0901961
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.2   0.8   0.02973   0.3955  564    0.235294   9.05882
i 4    3.36  0.8   0.03088   0       844    0.196078   9.21569
i 4    3.36  0.8   0.03088   0       916    0.196078   9.21569
//ins  strt  dur   pitch  accent  bias
i 10   3.36  1.2   7.34   0.249   0.0784314
i 10   3.36  1.2   9.28   0       0.0784314
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.44  0.8   0.03145   0       907    0.176471   9.29412
//ins  strt  dur   pitch  accent  bias
i 10   3.44  1.2   8.54   0       0.0745098
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.52  2.4   0.03203   0.1831  944    0.156863   9.37255
//ins  strt  dur   pitch  accent  bias
i 10   3.52  1.2   10.16  0       0.0705882
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.68  2.24  0.03317   0       875    0.117647   9.52941
i 4    3.76  2.16  0.03375   0       999    0.0980392  9.60784
//ins  strt  dur   pitch  accent  bias
i 10   3.76  1.2   6.81   0.1831  0.0588235
i 10   3.76  1.2   10.38  0       0.0588235
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.92  2     0.0349    0.249   737    0.0588235  9.76471
i 4    3.92  2     0.0349    0       1072   0.0588235  9.76471
//ins  strt  dur   pitch  accent  bias
i 10   4     1.2   5.64   0.3955  0.0470588
//ins  strt  dur   amp       accent  noise  pan        pitch
i 4    4.16  1.76  0.03662   0       468    0          10
//ins  strt  dur   pitch  accent  bias
i 10   4.16  1.2   8.44   0       0.0392157
i 10   4.16  1.2   9.16   0       0.0392157
i 10   4.24  1.2   9.07   0       0.0352941
i 10   4.32  1.2   9.44   0.1831  0.0313725
i 10   4.48  1.2   8.75   0       0.0235294
i 10   4.56  1.2   9.99   0       0.0196078
i 10   4.72  1.2   7.37   0.249   0.0117647
i 10   4.72  1.2   10.72  0       0.0117647
i 10   4.96  0.96  4.68   0       0
//ins  strt  dur   time
i 99   4.96  4     5
</CsScore>
</CsoundSynthesizer>
