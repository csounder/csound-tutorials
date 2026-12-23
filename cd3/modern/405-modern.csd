<CsoundSynthesizer>
<CsOptions>
-odac -t60
</CsOptions>
<CsInstruments>
// 405-modern.csd: A Wheel That Changes the Tempo of the Score
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Three@global:i = ftgen(1, 0, 512, 10, 1, 1, 1)  // three equal partials

instr 405                                             // tempo controller
  wheel:k = linseg:k(p4, p3 * 0.5, p5, p3 * 0.5, p6)  // beats in a minute
  midicontrolchange 1, wheel, 30, 500
  tempo wheel, 60
endin

instr 406                                             // simple random pitch instrument
  freq:i = linrand:i(1500)
  env:k = expseg:k(p4, 0.2, p4 * 0.05)
  a1:a = oscili:a(env, freq + 550, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  tempo1  tempo2  tempo3
i 405  0     100  60      500     60
//ins  strt  dur  amp
i 406  0     .4   .15
i 406  0.5   .4   .15
i 406  1     .4   .15
i 406  1.5   .4   .15
i 406  2     .4   .15
i 406  2.5   .4   .15
i 406  3     .4   .15
i 406  3.5   .4   .15
i 406  4     .4   .15
i 406  4.5   .4   .15
i 406  5     .4   .15
i 406  5.5   .4   .15
i 406  6     .4   .15
i 406  6.5   .4   .15
i 406  7     .4   .15
i 406  7.5   .4   .15
i 406  8     .4   .15
i 406  8.5   .4   .15
i 406  9     .4   .15
i 406  9.5   .4   .15
i 406  10    .4   .15
i 406  10.5  .4   .15
i 406  11    .4   .15
i 406  11.5  .4   .15
i 406  12    .4   .15
i 406  12.5  .4   .15
i 406  13    .4   .15
i 406  13.5  .4   .15
i 406  14    .4   .15
i 406  14.5  .4   .15
i 406  15    .4   .15
i 406  15.5  .4   .15
i 406  16    .4   .15
i 406  16.5  .4   .15
i 406  17    .4   .15
i 406  17.5  .4   .15
i 406  18    .4   .15
i 406  18.5  .4   .15
i 406  19    .4   .15
i 406  19.5  .4   .15
i 406  20    .4   .15
i 406  20.5  .4   .15
i 406  21    .4   .15
i 406  21.5  .4   .15
i 406  22    .4   .15
i 406  22.5  .4   .15
i 406  23    .4   .15
i 406  23.5  .4   .15
i 406  24    .4   .15
i 406  24.5  .4   .15
i 406  25    .4   .15
i 406  25.5  .4   .15
i 406  26    .4   .15
i 406  26.5  .4   .15
i 406  27    .4   .15
i 406  27.5  .4   .15
i 406  28    .4   .15
i 406  28.5  .4   .15
i 406  29    .4   .15
i 406  29.5  .4   .15
i 406  30    .4   .15
i 406  30.5  .4   .15
i 406  31    .4   .15
i 406  31.5  .4   .15
i 406  32    .4   .15
i 406  32.5  .4   .15
i 406  33    .4   .15
i 406  33.5  .4   .15
i 406  34    .4   .15
i 406  34.5  .4   .15
i 406  35    .4   .15
i 406  35.5  .4   .15
i 406  36    .4   .15
i 406  36.5  .4   .15
i 406  37    .4   .15
i 406  37.5  .4   .15
i 406  38    .4   .15
i 406  38.5  .4   .15
i 406  39    .4   .15
i 406  39.5  .4   .15
i 406  40    .4   .15
i 406  40.5  .4   .15
i 406  41    .4   .15
i 406  41.5  .4   .15
i 406  42    .4   .15
i 406  42.5  .4   .15
i 406  43    .4   .15
i 406  43.5  .4   .15
i 406  44    .4   .15
i 406  44.5  .4   .15
i 406  45    .4   .15
i 406  45.5  .4   .15
i 406  46    .4   .15
i 406  46.5  .4   .15
i 406  47    .4   .15
i 406  47.5  .4   .15
i 406  48    .4   .15
i 406  48.5  .4   .15
i 406  49    .4   .15
i 406  49.5  .4   .15
</CsScore>
</CsoundSynthesizer>
