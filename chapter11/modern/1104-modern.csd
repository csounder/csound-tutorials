<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1104-modern.csd: Additive Synthesis with a Dynamic Spectrum
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // sine wave
Amp1@global:i  = ftgen(11, 0, 1024, 9, 0.5, 1, 55, 1.3, 2.3, 40, 2.6, 1.32, 35, 3.45, 3, 20)  // first component, amplitude
Freq1@global:i = ftgen(12, 0, 1024, 9, 1, 1, 90, 1.3, 2.3, 84, 1.6, 1.32, 75, 2.45, 3, 60)  // first component, frequency
Amp2@global:i  = ftgen(21, 0, 1024, 9, 0.7, 3, 66, 1.63, 2.2, 37, 3.36, 4.32, 16, 1.45, 3, 12)  // second component, amplitude
Freq2@global:i = ftgen(22, 0, 1024, 9, 1, 1, 10, 2.6, 1.13, 84, .8, 2.46, 75, 4.9, 1.5, 60)  // second component, frequency
Amp3@global:i  = ftgen(31, 0, 1024, 9, 2.1, 1, 22, 4.18, 6.6, 111, 1.12, 1.1, 5, 5.15, 9, 36)  // third component, amplitude
Freq3@global:i = ftgen(32, 0, 1024, 9, 1, 1, 79, 2.6, 1.13, 84, .8, 2.46, 75, 4.9, 1.5, 60)  // third component, frequency
Amp4@global:i  = ftgen(41, 0, 1024, 9, 6.62, 2.5, 44, 7.1, 2.2, 48, 2.89, 3.5, 1)  // fourth component, amplitude
Freq4@global:i = ftgen(42, 0, 1024, 9, 0.2, 1.6, 179, 2.55, 1.2, 4, .16, 4.12, 123)  // fourth component, frequency
Amp5@global:i  = ftgen(51, 0, 1024, 9, 8.4, 0.25, 188, 1.02, 9.9, 8, 4.48, 4.4, 100, 1.37, 2.25, 90)  // fifth component, amplitude
Freq5@global:i = ftgen(52, 0, 1024, 9, 0.25, 4, 79, 5.4, .42, 184, .8, 9.12, 57, 1.24, 6, 6)  // fifth component, frequency
Amp6@global:i  = ftgen(61, 0, 1024, 9, 1.62, .25, 8, 5.1, 9.9, 180, .89, 4.4, 1, 3, 2.4, 30, 6.85, 2.25, 270)  // sixth component, amplitude
Freq6@global:i = ftgen(62, 0, 1024, 9, 1.25, 4, 79, 2.55, 2.1, 48, .16, 9.12, 37, 2.4, 3, 7, 5.96, 6, 160)  // sixth component, frequency
Pan1@global:i  = ftgen(71, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // panning
Pan2@global:i  = ftgen(72, 0, 1024, 10, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1)  // panning
Pan3@global:i  = ftgen(73, 0, 1024, 9, 1.5, 0.8, 180, 2.4, 0.78, 170, 3.5, 0.8, 160, 4.6, 0.65, 140)  // panning
Pan4@global:i  = ftgen(74, 0, 1024, 9, 1.3, 0.5, 170, 3.34, 0.6, 190, 4.7, 0.7, 140, 5.33, 0.35, 200)  // panning

// gains for a position: -1 is the left speaker, 1 the right, and beyond them is allowed
opcode WidePan(pan:k):(k, k)
  left:k = 0
  right:k = 0
  if pan < -1 then
    left = 2 / (1 + pan * pan)
  elseif pan > 1 then
    right = 2 / (1 + pan * pan)
  else
    left = sqrt(0.5) * (1 - pan) / sqrt(1 + pan * pan)
    right = sqrt(0.5) * (1 + pan) / sqrt(1 + pan * pan)
  endif
  xout(left, right)
endop

// one component: its amplitude and frequency wander along two tables
opcode Partial(amp:i, freq:i, ampDev:i, freqDev:i, ampTab:i, freqTab:i):(a)
  ampMove:k = oscil1(0, amp * ampDev, p3, ampTab)
  freqMove:k = oscil1(0, freq * freqDev, p3, freqTab)
  xout(poscil:a(amp + ampMove, freq + freqMove, Sine))
endop

instr 1104
  amp:i = p4
  freq:i = p5                          // reference frequency
  attack:i = p6
  decay:i = p7
  ampDev:i = p8 / 100                  // largest changes, from percent
  freqDev:i = p9 / 100
  panTable:i = p34

  env:k = linen(amp, attack, p3, decay)
  sig1:a = Partial(p10, p11 * freq, ampDev, freqDev, p12, p13)
  sig2:a = Partial(p14, p15 * freq, ampDev, freqDev, p16, p17)
  sig3:a = Partial(p18, p19 * freq, ampDev, freqDev, p20, p21)
  sig4:a = Partial(p22, p23 * freq, ampDev, freqDev, p24, p25)
  sig5:a = Partial(p26, p27 * freq, ampDev, freqDev, p28, p29)
  sig6:a = Partial(p30, p31 * freq, ampDev, freqDev, p32, p33)
  sum:i = p10 + p14 + p18 + p22 + p26 + p30
  mix:a = env * (sig1 + sig2 + sig3 + sig4 + sig5 + sig6) / sum

  pan:k = oscil1(0, 2, p3, panTable)
  left:k, right:k = WidePan(pan)
  out(left * mix, right * mix)
endin
</CsInstruments>
<CsScore>
//ins   strt   dur   amp    frq   atk   dec   ampd  frqd  a1    f1  at1  ft1  a2    f2    at2  ft2  a3    f3    at3  ft3  a4    f4    at4  ft4  a5    f5    at5  ft5  a6    f6    at6  ft6  pan
i 1104  0      5     0.21   100   1     1.5   20    5     1     1   11   12   0.86  2.01  21   22   0.77  3.02  31   32   0.68  4.03  41   42   0.59  5.04  51   52   0.5   6.05  61   62   11
i 1104  2      7     0.33   107   2     1.5   20    10    0.05  1   12   11   0.68  1.35  22   21   0.79  1.78  32   31   0.67  2.13  42   41   0.59  2.55  52   51   0.82  3.23  62   61   74
i 1104  5      7     0.33   222   2     1.5   20    10    0.7   1   12   11   0.68  1.35  22   21   0.79  1.78  32   31   0.67  2.13  42   41   0.59  2.55  52   51   0.82  3.23  62   61   22
i 1104  5.59   4.35  0.12   4316  1.5   2     30    8     0.8   1   12   11   0.7   1.35  61   62   0.6   1.78  52   52   0.5   1.13  22   22   0.55  1.55  41   42   0.76  1.23  32   31   73
i 1104  5.6    10.3  0.33   62    3.5   3     20    10    0.97  1   12   11   0.79  1.23  32   31   0.68  1.34  22   21   0.59  2.45  52   51   0.67  2.63  42   41   0.82  3.76  62   61   71
i 1104  6.1    3.25  0.09   5555  1.5   1.5   30    8     0.8   1   32   21   0.7   1.35  42   51   0.6   1.78  12   61   0.5   1.13  62   11   0.55  1.55  51   42   0.76  1.23  22   31   41
i 1104  6.5    1.3   0.36   250   1     0.05  20    5     0.8   1   62   61   0.7   2.35  52   51   0.6   3.78  42   41   0.5   4.13  32   31   0.55  5.55  22   21   0.76  6.23  12   11   71
i 1104  7.2    0.95  0.36   324   0.6   0.05  30    8     0.8   1   22   21   0.7   2.35  52   51   0.6   3.78  62   61   0.5   4.13  11   12   0.55  5.55  41   42   0.76  6.23  31   32   72
i 1104  7.5    8     0.075  1000  2.5   3.5   15    2     1     1   11   12   0.86  2.01  21   22   0.77  3.02  31   32   0.68  4.03  41   42   0.59  5.04  51   52   0.5   6.05  61   62   73
i 1104  7.65   8     0.075  993   1.5   3.5   15    2     1     1   12   11   0.86  2.01  21   22   0.77  3.02  32   31   0.68  4.03  41   42   0.59  5.04  52   51   0.5   6.05  61   62   11
i 1104  9.35   0.6   0.21   850   0.05  0.15  20    5     0.8   1   22   11   0.7   2.35  32   61   0.6   3.78  52   51   0.5   4.13  42   21   0.55  5.55  62   41   0.76  6.23  12   31   74
i 1104  9.55   6     0.27   666   0.15  3     20    5     0.8   1   51   32   0.7   2.35  31   12   0.6   3.78  41   42   0.5   4.13  11   22   0.55  5.55  61   62   0.76  6.23  21   32   72
i 1104  10.66  1.45  0.09   6200  1.2   0.05  30    8     0.8   1   22   21   0.7   1.35  52   51   0.6   1.78  62   61   0.5   1.13  12   11   0.55  1.55  41   42   0.76  1.23  32   31   73
i 1104  11.87  1.5   0.18   1050  0.1   1.05  30    8     0.8   1   22   21   0.7   1.35  52   51   0.6   1.78  62   61   0.5   1.13  12   11   0.55  1.55  41   42   0.76  1.23  32   31   74
i 1104  12     3.85  0.15   7733  0.05  2.05  30    8     0.8   1   22   21   0.7   1.35  52   51   0.6   1.78  62   61   0.5   1.13  12   11   0.55  1.55  41   42   0.76  1.23  32   31   72
i 1104  12.05  4.75  0.09   9987  1     2     30    8     0.8   1   22   21   0.7   1.35  52   51   0.6   1.78  62   61   0.5   1.13  12   11   0.55  1.55  41   42   0.76  1.23  32   31   41
</CsScore>
</CsoundSynthesizer>
