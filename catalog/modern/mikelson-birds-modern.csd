<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-birds-modern.csd: The Birds
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)  // Triangle Wave 1
Tab3@global:i = ftgen(3, 0, 1024, -7, 0, 1024, 1)  // UpSaw/FadeIn/PanRL
Tab4@global:i = ftgen(4, 0, 1024, -7, 0, 512, 1, 512, 0)  // Tri/Pan RLR/Fade In&Out
Tab5@global:i = ftgen(5, 0, 1024, -7, 1, 1024, 0)  // DnSaw/FadeOut/PanLR
Tab6@global:i = ftgen(6, 0, 1024, -7, 1, 1024, 1)  // Const1/PanL
Tab7@global:i = ftgen(7, 0, 1024, -7, .5, 1024, .5)  // Const.5/PanC
Tab8@global:i = ftgen(8, 0, 1024, -7, 0, 1024, 0)  // Const0/PanR
Tab9@global:i = ftgen(9, 0, 1024, -7, 0, 256, 1, 768, 1)  // Voice Amp
Tab10@global:i = ftgen(10, 0, 1024, -7, .5, 256, .2, 768, .8)  // Voice Pan CRL
Tab11@global:i = ftgen(11, 0, 1024, -7, .5, 256, .8, 768, .2)  // Voice Pan CLR
Tab12@global:i = ftgen(12, 0, 1024, -7, 0, 256, 1, 512, 1, 256, 0)  // FadeIn-Hold-FadeOut
Tab13@global:i = ftgen(13, 0, 1024, 7, 1, 1024, -1)  // DownSaw2
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)
Tab42@global:i = ftgen(42, 0, 16384, 10, 1, 0, 0, 0, .1)
Tab43@global:i = ftgen(43, 0, 16384, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11)

// orchestra
zakinit 30, 30

// the birds
instr 42

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  wrbfm:i = p6
  wrbrt:i = p7
  wrbam:i = p8
  wave:i = p9
  ioutch:i = p10

  wbeg:i = (wrbfm > 0 ? 1 + wrbfm : 1 / (1 - wrbfm))      // determine whether to
  wend:i = (wrbfm > 0 ? 1 / (1 + wrbfm) : 1 - wrbfm)      // ramp up or down.

  kamp:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp, 0.01, 0) // declick

  // frequency modulation
  rate:k = linseg:k(wbeg, dur, wend)
  kfmod:k = oscil:k(wrbam * rate, wrbrt * rate, 1)
  kfmod = 1 + kfmod
  kfqc:k = kfmod * ifqc

  aout:a = oscil:a(kamp * kfmod, kfqc, wave)

  zawm aout, ioutch

endin

// mixer
instr 100

  dur:i = p3
  amp:i = p4
  chin:i = p5
  ipan:i = p6
  ifader:i = p7
  ioutch:i = p8

  sig1:a = zar(chin)                                      // read input channel 1

  kfader:k = oscil:k(1, 1 / dur, ifader)
  panner:k = oscil:k(1, 1 / dur, ipan)

  gl1:k = kfader * sqrt(panner)                           // left gain
  gr1:k = kfader * sqrt(1 - panner)                       // right gain

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.002, amp, 0.002, 0) // declick

  sigl:a = sig1 * gl1                                     // scale and sum
  sigr:a = sig1 * gr1

  outs dclick * sigl, dclick * sigr                       // output stereo pair
  zaw dclick * kfader * sig1, ioutch                      // output postfader

endin

// clear audio & control channels
instr 110

  zacl 0, 30                                              // clear audio channels 0 to 30
  zkcl 0, 30                                              // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// SCORE
//   Sta   Dur
a0 0 20  // advance

// Sine Wave

// Mixer Tables
// 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5

// The Birds
//   Sta  Dur Amp   Pitch WarbFM WarbRate WarbAM Wave OutCh
i 42 20.0 1.5 .0183 11.00 1.2    12       .20    1    4
i 42 23.0 0.5 .0366 11.09 -2.9   74       .50    .    .
i 42 25.2 1.0 .0427 12.05 2.1    20       .04    .    .
i 42 27.0 1.0 .0305 11.04 1.1    14       .18    .    .
i 42 29.4 1.2 .0916 10.09 1.2    34       .38    .    .
i 42 30.5 0.5 .0427 12.00 -2.7   82       .52    .    .
i 42 31.2 0.5 .0366 12.00 -2.5   30       .80    .    .
i 42 33.2 1.0 .134  12.01 2.1    20       .04    .    .
i 42 34.5 0.5 .0977 12.02 -2.5   80       .48    .    .
i 42 35.2 0.7 .0671 11.08 -1.2   10       .80    .    .
i 42 36.0 1.0 .0305 11.02 2.1    16       .38    .    .
i 42 37.6 1.5 .11   11.03 1.2    12       .20    .    .
i 42 38.0 1.0 .061  11.07 1.1    14       .18    .    .
i 42 24.3 0.7 .0244 11.02 .2     60       .52    43   5
i 42 24.7 1.5 .0305 11.04 .5     15       .28    .    .
i 42 28.2 1.2 .0366 10.11 -2.5   6        .49    .    .
i 42 32.3 0.7 .0427 11.02 .2     60       .52    .    .
i 42 33.7 1.5 .061  11.04 .8     15       .28    .    .
i 42 34.2 1.0 .0977 12.00 -1.5   80       .49    .    .
i 42 35.8 0.4 .0427 11.04 .4     50       .32    .    .
i 42 36.2 1.2 .0977 10.08 -.5    8        .29    .    .
i 42 36.5 0.3 .128  11.00 2.2    4.1      .74    .    .
i 42 +    0.3 .0702 11.00 2.3    4.2      .76    .    .
i 42 .    0.3 .104  11.01 2.4    4.3      .78    .    .
i 42 .    0.3 .0763 11.01 2.5    4.4      .80    .    .
i 42 36.9 0.3 .0366 11.09 1.3    74       .40    .    .
i 42 37.2 1.2 .11   11.00 -1.1   12       .20    .    .
i 42 38.2 1.7 .0977 11.04 -.8    42       .60    .    .
i 42 38.7 0.7 .0519 12.02 1.5    62       .29    .    .
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta  Dur  Amp Ch Pan Fader OutCh
i 100 20.0 20.0 2   4  3   4     20
i 100 20.0 20.0 2   5  5   11    20

// Clear ZAK
// Clear Channels
i 110 0 40
</CsScore>
</CsoundSynthesizer>
