<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-sublimation-modern.csd: Sublimation
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// globals

smsps:k = 32

// global reverb sends

gaL@global:a init 0
gaR@global:a init 0

// function tables for waveforms

gTblSz@global:i = 262144

// sine
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// global reverb instrument

instr 1
  aL:a, aR:a reverbsc gaL, gaR, p4, p5, sr / 1.5, p6, 0
  outs (gaL + aL)*0.363, (gaR + aR)*0.363
  // outs gaL, gaR
  gaL = 0
  gaR = 0
endin

// combination tone chord organ: given a note and a ratio, produces the chord formed
// by that interval plus the set of notes equivalent to the combination tones produced
// by that interval

instr 2

  dur:i = p3                    // duration
  amp:i = p4 / 9                // amplitude
  ifn:i = p5                    // function table number (waveform)
  pch1:i = p6                   // primary pitch (as a frequency)
  mmm:i = p7                    // numerator of dyad
  nnn:i = p8                    // denominator of dyad
  ilr:i = p9                    // 1.0 = left <-> 0.0 = right
  flag:i = p10                  // 1 => use periodicity pitch, 0 => don't use it

  pch2:i = pch1 * (mmm / nnn)   // secondary pitch (primary * ratio)
  idiff:i = pch2 - pch1         // difference tone
  idiff2:i = (2 * pch2) - pch1  // 2nd order difference tone
  idiff3:i = (3 * pch2) - (2 * pch1) // 3rd order difference tone
  iper:i = pch1 / nnn           // periodicity pitch, shifted up one 8ve
  isum:i = pch1 + pch2          // summation tone
  isum2:i = (2 * pch1) + pch2   // 2nd order summation tone

  ae:a = linen:a(amp, 10, dur, 10) // amplitude envelope

  // asig1   poscil  ae, ipch1, ifn
  sig2:a = poscil:a(ae, pch2, ifn)
  adiff:a = poscil:a(ae, idiff, ifn)
  adiff2:a = poscil:a(ae, idiff2, ifn)
  adiff3:a = poscil:a(ae, idiff3, ifn)
  aper:a = poscil:a(ae, iper, ifn)
  asum:a = poscil:a(ae, isum, ifn)
  asum2:a = poscil:a(ae, isum2, ifn)

  if (flag == 0) then
  goto NO_PERIODICITY_PITCH
  endif

  aout:a = sig2 + adiff + adiff2 + adiff3 + aper + asum + asum2
  goto OUT

NO_PERIODICITY_PITCH:
  aout = sig2 + adiff + adiff2 + adiff3 + asum + asum2

OUT:
  gaL = gaL + (aout * ilr)
  gaR = gaR + (aout * (1 - ilr))

endin
</CsInstruments>
<CsScore>
// score macros

// base pitch * ratio

// duration of piece

// score

t 0 30

// global reverb
i 1 0 361 .95 15360 .2

// WTP Opening Chord
// combos, successively
i 2 0 210 .14 1 120 3 2 .9 1
i 2 . .   .   . 180 7 6 .7 1
i 2 . .   .   . 210 8 7 .5 1
i 2 . .   .   . 240 9 8 .3 1
i 2 . .   .   . 270 4 3 .1 1

// WTP Opening Chord
// combos against the base
i 2 30 180 .14 1 30 4  1 .96 1
i 2 .  .   .   . .  6  . .8  1
i 2 .  .   .   . .  7  . .64 1
i 2 .  .   .   . .  8  . .48 1
i 2 .  .   .   . .  9  . .32 1
i 2 .  .   .   . .  12 . .16 1

// WTP Magic Chord
// combos against the base
i 2 60 150 .14 1 1.875 81  1 1    0
i 2 .  .   .   . .     84  . .875 0
i 2 .  .   .   . .     108 . .75  0
i 2 .  .   .   . .     112 . .625 0
i 2 .  .   .   . .     144 . .5   0
i 2 .  .   .   . .     162 . .375 0
i 2 .  .   .   . .     192 . .25  0
i 2 .  .   .   . .     216 . .125 0

// WTP Magic Opening Chord
// combos against the base
i 2 120 180 .14 1 .46875 512  1 .990  0
i 2 .   .   .   . .      567  . .9186 0
i 2 .   .   .   . .      588  . .8472 0
i 2 .   .   .   . .      756  . .7758 0
i 2 .   .   .   . .      784  . .7044 0
i 2 .   .   .   . .      784  . .633  0
i 2 .   .   .   . .      896  . .5616 0
i 2 .   .   .   . .      1008 . .4902 0
i 2 .   .   .   . .      1024 . .4188 0
i 2 .   .   .   . .      1134 . .3474 0
i 2 .   .   .   . .      1152 . .276  0
i 2 .   .   .   . .      1344 . .2046 0
i 2 .   .   .   . .      1512 . .1332 0
i 2 .   .   .   . .      1546 . .0618 0

// WTP Magic Chord
// combos, successively
i 2 210 135 .14 1 151.875 28 27 .8571 0
i 2 .   .   .   . 157.5   9  7  .7142 0
i 2 .   .   .   . 202.5   28 27 .5713 0
i 2 .   .   .   . 210     9  7  .4284 0
i 2 .   .   .   . 270     9  8  .2855 0
i 2 .   .   .   . 303.75  32 27 .1426 0
i 2 .   .   .   . 360     9  8  0     0

// WTP Opening Chord
// combos against the base
i 2 270 90 .14 1 30 4  1 1  1
i 2 .   .  .   . .  6  . .8 1
i 2 .   .  .   . .  7  . .6 1
i 2 .   .  .   . .  8  . .4 1
i 2 .   .  .   . .  9  . .2 1
i 2 .   .  .   . .  12 . 0  1

e
</CsScore>
</CsoundSynthesizer>
