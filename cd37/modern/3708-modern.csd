<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3708-modern.csd: Harmonics and a Heartbeat
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Fn114@global:i = ftgen(114, 0, 256, 10, 1)  // SINE
Fn127@global:i = ftgen(127, 0, 256, 7, 0, 32, 1, 128, 1, 64, 1, 32, 0)  // FADE IN AND OUT

instr 8         // eleven harmonics, shaped by a heart
  freq:k = p5   // p5: first harmonic
  nterw:i = p6  // p6: depth of the pitch movement (1 to 4/3)
  iff:i = p7    // p7: shape of each harmonic
  bal:i = p8    // p8: panorama (from left)
  iampl:i = p9  // p9: max amplitude
  ifa:i = p10   // p10: amplitude function
  a1:a = soundin(p4) // p4: the sound file
  // eleven filters take the heart apart, and RMS smooths each part
  amp1:a = reson(a1 / 5, freq, freq, 2)
  ampp1:k = rms(amp1)
  amp2:a = reson(a1 / 5, 2 * freq, freq, 2)
  ampp2:k = rms(amp2)
  amp3:a = reson(a1 / 5, 3 * freq, freq, 2)
  ampp3:k = rms(amp3)
  amp4:a = reson(a1 / 5, 4 * freq, freq, 2)
  ampp4:k = rms(amp4)
  amp5:a = reson(a1 / 5, 5 * freq, freq, 2)
  ampp5:k = rms(amp5)
  amp6:a = reson(a1 / 5, 6 * freq, freq, 2)
  ampp6:k = rms(amp6)
  amp7:a = reson(a1 / 5, 7 * freq, freq, 2)
  ampp7:k = rms(amp7)
  amp8:a = reson(a1 / 5, 8 * freq, freq, 2)
  ampp8:k = rms(amp8)
  amp9:a = reson(a1 / 5, 9 * freq, freq, 2)
  ampp9:k = rms(amp9)
  amp10:a = reson(a1 / 5, 10 * freq, freq, 2)
  ampp10:k = rms(amp10)
  amp11:a = reson(a1 / 5, 11 * freq, freq, 2)
  ampp11:k = rms(amp11)
  // the harmonics are in two groups that move in opposite directions
  freq1:k = expseg:k(1, p3 / 4, nterw, p3 / 4, 1, p3 / 4, 1 / nterw, p3 / 4, 1)
  freq2:k = expseg:k(1, p3 / 4, 1 / nterw, p3 / 4, 1, p3 / 4, nterw, p3 / 4, 1)
  kf1:k = 1 * freq * freq1
  skl1:a = oscil:a(ampp1, kf1, iff)
  out1:a = reson(skl1, kf1, freq / 100, 1)
  kf2:k = 2 * freq * freq2
  skl2:a = oscil:a(ampp2, kf2, iff)
  out2:a = reson(skl2, kf2, freq / 100, 1)
  kf3:k = 3 * freq * freq2
  skl3:a = oscil:a(ampp3, kf3, iff)
  out3:a = reson(skl3, kf3, freq / 100, 1)
  kf4:k = 4 * freq * freq1
  skl4:a = oscil:a(ampp4, kf4, iff)
  out4:a = reson(skl4, kf4, freq / 100, 1)
  kf5:k = 5 * freq * freq1
  skl5:a = oscil:a(ampp5, kf5, iff)
  out5:a = reson(skl5, kf5, freq / 100, 1)
  kf6:k = 6 * freq * freq2
  skl6:a = oscil:a(ampp6, kf6, iff)
  out6:a = reson(skl6, kf6, freq / 100, 1)
  kf7:k = 7 * freq * freq2
  skl7:a = oscil:a(ampp7, kf7, iff)
  out7:a = reson(skl7, kf7, freq / 100, 1)
  kf8:k = 8 * freq * freq1
  skl8:a = oscil:a(ampp8, kf8, iff)
  out8:a = reson(skl8, kf8, freq / 100, 1)
  kf9:k = 9 * freq * freq1
  skl9:a = oscil:a(ampp9, kf9, iff)
  out9:a = reson(skl9, kf9, freq / 100, 1)
  f10:k = 10 * freq * freq2
  skl10:a = oscil:a(ampp10, f10, iff)
  out10:a = reson(skl10, f10, freq / 100, 1)
  f11:k = 11 * freq * freq2
  skl11:a = oscil:a(ampp11, f11, iff)
  out11:a = reson(skl11, f11, freq / 100, 1)
  aout:a = out1 + out2 + out3 + out4 + out5 + out6 + out7 + out8 + out9 + out10 + out11
  kampl:k = oscil:k(iampl, 1 / p3, ifa)
  outch 1, aout * kampl * bal * 0.55, 2, aout * kampl * (1 - bal) * 0.55
endin
</CsInstruments>
<CsScore>
// ONE TONE
//ins  strt  dur  file        freq   move    shape  pan  amp  ampfn
i 8    0     11   "v94.flac"  110    1       114    .5   1    127

// A MAJOR TRIAD, AND THE HARMONICS MOVE BY A FOURTH
//ins  strt  dur  file        freq   move    shape  pan  amp  ampfn
i 8    11.5  11   "v94.flac"  110    1.3333  114    .7   1    127
i 8    11.5  11   "v94.flac"  137.5  1.3333  114    .3   1    127
i 8    11.5  11   "v94.flac"  165    1.3333  114    .5   1    127
</CsScore>
</CsoundSynthesizer>
