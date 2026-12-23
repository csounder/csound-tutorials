<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3705-modern.csd: Tremolo and Glissando
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice4@global:i  = ftgen(4, 0, 262144, 1, "v4.flac", 0, 0, 0)  // THE LETTER A
Voice28@global:i = ftgen(28, 0, 524288, 1, "v28.flac", 0, 0, 0)  // THE LETTER O
Voice38@global:i = ftgen(38, 0, 524288, 1, "v38.flac", 0, 0, 0)  // THE LETTER Y
Fn102@global:i   = ftgen(102, 0, 256, 7, 1, 256, 1)  // ALWAYS 1
Fn105@global:i   = ftgen(105, 0, 256, 7, 1, 256, 0)  // LINE DOWN
Fn106@global:i   = ftgen(106, 0, 256, -7, .5, 32, .75, 64, .25, 64, .75, 64, .25, 32, .5)  // MOVES LEFT AND RIGHT
Fn118@global:i   = ftgen(118, 0, 256, 5, 1, 256, .1)  // EXPONENTIAL DECAY
Fn119@global:i   = ftgen(119, 0, 256, 7, 0, 128, 1, 128, 0)  // TRIANGLE
Fn120@global:i   = ftgen(120, 0, 256, 7, 0, 256, 1)  // LINE UP
Fn128@global:i   = ftgen(128, 0, 256, 7, 1, 100, 1, 156, .8)  // 1, THEN DOWN TO .8

ggain@global:i = 1.9  // level of the whole piece
instr 5               // amplitude from a function that repeats
  ifamp:i = p4        // p4: amplitude function (shape of one cycle-may be repeated with frequency changing in time)
  inf:i = p5          // p5: sound file function number
  bal:i = p6          // p6: panorama
  iampl:i = p7        // p7: amplitude (from 1 to 0)
  fster:i = p8        // p8: amplitude modification function number
  ffamp:i = p9        // p9: max amplitude of frequency changing
  amp:i = p10         // p10: max frequency in relation to 200
  iff:i = p11         // p11: frequency change function
  stor:i = p12        // p12: pitch coefficient
  rev:i = p13         // p13: add global reverb or not: 1 yes, 0 no
  filtr:i = p14       // p14: add global filter or not: 1 yes, 0 no
  fre:k = oscil:k(ffamp, 1 / p3, fster)
  kfamp:k = oscil:k(1, fre, ifamp)
  freq:k = oscil:k(amp, 1 / p3, iff)
  kampl:k = kfamp * iampl // amplitude modification
  frequ:k = freq + stor // frequency change
  aout:a = loscil(kampl, frequ, inf, 200)
  if filtr == 0 goto cont1
  gfiltr@global:a = aout
  goto cont2
cont1:
  outch 1, ggain * (aout * bal), 2, ggain * (aout * (1 - bal))
cont2:
  if rev == 0 goto cont
  grev@global:a = aout
cont:
endin
</CsInstruments>
<CsScore>
// A, FASTER AND FASTER
//ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    0     5    119    4      0.5  0.7  120     14    200   102  0    0    0

// Y, SLOWER AND SLOWER, SHARP ATTACKS
//ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    5.5   6.7  118    38     0.3  0.7  105     12    200   128  0    0    0

// O, FALLING
//ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    12.7  8    119    28     0.7  0.7  106     20    260   105  40   0    0
</CsScore>
</CsoundSynthesizer>
