<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 503-modern.csd: One-Key-Play
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // sine wave
Queue@global:i = ftgen(2, 0, 64, -2, 8.07, 0.3, 1, 0.9, 8.07, 0.3, 2, 0.9, 8.09, 0.35, 3, 0.7, 9.00, 0.4, 5, 0.5, 8.11, 0.4, 2, 0.4, 8.07, 0.35, 1.5, 0.3, 8.04, 0.3, 1, 0.2, 8.02, 0.3, 3, 0.5, 8.05, 0.4, 6, 0.8, 8.04, 0.35, 4, 0.9, 8.02, 0.3, 2, 0.6, 8.00, 0.45, 7, 0.5)  // pitch, amplitude, index and pan of twelve notes

gnext@global:i = 0               // the next note of the queue

instr 503                        // each key plays the next note of the table
  key:i = p4                     // any key will do
  vel:i = p5                     // the performer's own parameter
  midinoteonkey key, vel
  pch:i = table:i(gnext * 4, 2)  // four parameters for every note
  amp:i = table:i(gnext * 4 + 1, 2)
  ndx:i = table:i(gnext * 4 + 2, 2)
  ipan:i = table:i(gnext * 4 + 3, 2)
  gnext = (gnext + 1) % 12       // twelve notes in the queue
  env:k = linsegr:k(0, 0.01, 1, 0.3, 0.6, 0.2, 0)
  a1:a = foscili(env * amp * vel / 127, cpspch(pch), 1, 1, ndx * env, 1)
  outch 1, a1 * sqrt(ipan), 2, a1 * sqrt(1 - ipan)
endin
</CsInstruments>
<CsScore>
// A FREE PERFORMANCE
//ins  strt   dur   key  vel
i 503  0      0.5   60   90
i 503  0.55   0.45  60   80
i 503  1.05   0.4   60   90
i 503  1.5    0.85  60   127
i 503  2.4    0.4   60   100
i 503  2.8    0.4   60   90
i 503  3.2    0.5   60   80
i 503  3.75   0.4   60   90
i 503  4.2    0.45  60   120
i 503  4.7    0.75  60   110
i 503  5.5    1.2   60   90
i 503  6.8    2.5   60   100

// THE SAME NOTES, PLAYED FASTER
//ins  strt   dur   key  vel
i 503  10     .25   60   60
i 503  10.13  .25   60   65
i 503  10.29  .25   60   70
i 503  10.47  .25   60   75
i 503  10.67  .25   60   80
i 503  10.9   .25   60   85
i 503  11.15  .25   60   90
i 503  11.43  .25   60   95
i 503  11.73  .25   60   100
i 503  12.05  .25   60   105
i 503  12.4   .25   60   110
i 503  12.77  .25   60   115
</CsScore>
</CsoundSynthesizer>
