<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1801-modern.csd: Three Instruments of the Manipulator
// Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Drums@global:i  = ftgen(1, 0, 128, -2, 0)  // which sample each note plays
Volume@global:i = ftgen(3, 0, 32, -7, 1, 32, 1)  // the volume of each sample
Drum@global:i   = ftgen(11, 0, 0, 1, "drum.wav", 0, 0, 0)  // bass drum
Rim@global:i    = ftgen(12, 0, 0, 1, "rimshot.aif", 0, 0, 0)  // rim shot
Hat@global:i    = ftgen(13, 0, 0, 1, "hat.wav", 0, 0, 0)  // hi-hat
Gong@global:i   = ftgen(14, 0, 0, 1, "gong.wav", 0, 0, 0)  // metal
Sine@global:i   = ftgen(5, 0, 1024, 10, 1)  // sine wave

gbuss1@global:a init 0
gbuss2@global:a init 0
gbuss3@global:a init 0

instr 1                    // wavetable drums
  num:i = p4               // note number
  amp:i = p5
  cps:i = cpsmidinn(num)
  fno:i = table:i(num, 1)  // look up the sample
  bas:i = cps              // every drum plays at its own speed
  vol:i = table:i(fno, 3)  // look up its volume
  bal:i = vol * amp
  a1:a loscil bal, cps * p6, fno, bas, 0
  gbuss1 = gbuss1 + a1
endin

instr 2                    // wavetable filter sweep
  iamp:i = p5
  cps:i = cpsmidinn(p4)
  bas:i = cpsoct(8)        // original frequency of the sample
  bend:k = linseg:k(p6, p3, p7) // the pitch bend moves the filter, in octaves
  res:k = cpsoct(octcps(220) + bend + 0.5)
  kamp:k = linenr:k(iamp, 1 - iamp, 2 * (1 - iamp) + 0.01, 0.005)
  puls:k = oscil:k(0.5, p8, 5) // amplitude modulation
  a0:a loscil kamp * (0.5 + puls), cps, 14, bas, 0
  a1:a = reson(a0, res, 100)
  a2:a = balance2(a1, a0)
  gbuss2 = gbuss2 + a2
endin

instr 3                    // waveguide bass guitar
  amp:i = p5
  cps:i = cpsmidinn(p4)
  aw0:i = 3                // db loss for the fundamental
  awpi:i = 6               // db loss for the nyquist frequency
  pick:k = p6              // pick position
  pickup:i = p7            // pickup position
  xcite:a = a(0)
  plk:a = wgpluck(cps, amp, pick, pickup, aw0, awpi, xcite)
  env:k = linseg:k(1, p3 - 0.02, 1, 0.02, 0)
  gbuss3 = gbuss3 + plk * env
endin

instr 4                    // mixes the three buses
  left:a = gbuss1 * 0.9 + gbuss2 * 1.2 + gbuss3
  right:a = gbuss1 * 0.9 + gbuss2 * 0.6 + gbuss3
  outch 1, left, 2, right
  gbuss1 = 0
  gbuss2 = 0
  gbuss3 = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  note  amp  speed
i 1    0     .5   36    .8   1
i 1    0     .2   42    0.3  1
i 1    0.25  .2   42    0.5  1
i 1    0.5   .4   38    .7   1
i 1    0.5   .2   42    0.3  1
i 1    0.75  .5   36    .8   1
i 1    0.75  .2   42    0.5  1
i 1    1     .5   36    .8   1
i 1    1     .2   42    0.3  1
i 1    1.25  .2   42    0.5  1
i 1    1.5   .4   38    .7   1
i 1    1.5   .2   42    0.3  1
i 1    1.75  .5   36    .8   1
i 1    1.75  .2   42    0.5  1
i 1    2     .5   36    .8   1
i 1    2     .2   42    0.3  1
i 1    2.25  .2   42    0.5  1
i 1    2.5   .4   38    .7   1
i 1    2.5   .2   42    0.3  1
i 1    2.75  .5   36    .8   1
i 1    2.75  .2   42    0.5  1
i 1    3     .5   36    .8   1
i 1    3     .2   42    0.3  1
i 1    3.25  .2   42    0.5  1
i 1    3.5   .4   38    .7   1
i 1    3.5   .2   42    0.3  1
i 1    3.75  .5   36    .8   1
i 1    3.75  .2   42    0.5  1
i 1    4     .5   36    .8   1
i 1    4     .2   42    0.3  1
i 1    4.25  .2   42    0.5  1
i 1    4.5   .4   38    .7   1
i 1    4.5   .2   42    0.3  1
i 1    4.75  .5   36    .8   1
i 1    4.75  .2   42    0.5  1
i 1    5     .5   36    .8   1
i 1    5     .2   42    0.3  1
i 1    5.25  .2   42    0.5  1
i 1    5.5   .4   38    .7   1
i 1    5.5   .2   42    0.3  1
i 1    5.75  .5   36    .8   1
i 1    5.75  .2   42    0.5  1
i 1    6     .5   36    .8   1
i 1    6     .2   42    0.3  1
i 1    6.25  .2   42    0.5  1
i 1    6.5   .4   38    .7   1
i 1    6.5   .2   42    0.3  1
i 1    6.75  .5   36    .8   1
i 1    6.75  .2   42    0.5  1
i 1    7     .5   36    .8   1
i 1    7     .2   42    0.3  1.2
i 1    7.25  .2   42    0.5  1.2
i 1    7.5   .4   38    .7   1
i 1    7.5   .2   42    0.3  1.2
i 1    7.75  .5   36    .8   1
i 1    7.75  .2   42    0.5  1.2
//ins  strt  dur  note  amp  bend1  bend2  pulse
i 2    0     4    60    .5   0      3      8
i 2    4     4    55    .5   3      0      6
//ins  strt  dur    note  amp  pick  pickup
i 3    0     0.375  33    .5   0.15  .3
i 3    0.5   0.2    33    .5   0.15  .3
i 3    0.75  0.2    45    .5   0.15  .3
i 3    1     0.35   36    .5   0.15  .3
i 3    1.5   0.2    31    .5   0.15  .3
i 3    1.75  0.2    43    .5   0.15  .3
i 3    2     0.375  33    .5   0.3   .3
i 3    2.5   0.2    33    .5   0.3   .3
i 3    2.75  0.2    45    .5   0.3   .3
i 3    3     0.35   36    .5   0.3   .3
i 3    3.5   0.2    31    .5   0.3   .3
i 3    3.75  0.2    43    .5   0.3   .3
i 3    4     0.375  33    .5   0.45  .3
i 3    4.5   0.2    33    .5   0.45  .3
i 3    4.75  0.2    45    .5   0.45  .3
i 3    5     0.35   36    .5   0.45  .3
i 3    5.5   0.2    31    .5   0.45  .3
i 3    5.75  0.2    43    .5   0.45  .3
i 3    6     0.375  33    .5   0.6   .3
i 3    6.5   0.2    33    .5   0.6   .3
i 3    6.75  0.2    45    .5   0.6   .3
i 3    7     0.35   36    .5   0.6   .3
i 3    7.5   0.2    31    .5   0.6   .3
i 3    7.75  0.2    43    .5   0.6   .3
//ins  strt  dur
i 4    0     9
</CsScore>
</CsoundSynthesizer>
