<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-septieme-modern.csd: Septième
// Anthony M. Kozar Jr.. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1, .5, .1, .3, .5, .7, .9, .55, .2)  // the 'Septieme' waveform
Tab2@global:i = ftgen(2, 0, 65536, -19, 1, .5, 270, .5)  // inverted cosine envelope
Tab3@global:i = ftgen(3, 0, 8193, -19, .25, 1, 0, 0)  // 1st quadrant sine for pans

// Septieme.orc

// Anthony Kozar
// October 2005

// On the web at <http://anthonykozar.net/>
// Email

// Requires pans opcode plugin to render
// (available with Csound 5.04 or later for MacOS 9)

// Intrument 1 by Anthony Kozar.
// Instrument 99 is the work of another Csounder (see below for source).

// I am placing the portions of this Csound orchestra file
// that are my original work into the public domain.  I
// therefore waive all copyright interest in those portions.

// ; draft values
// ; kr      = 4410
// ; ksmps = 10

// ; final values

ga1@global:a init 0
ga2@global:a init 0

opcode pans, aa, akioo

  sig:a, kx:k, ifn:i, imode:i, offset:i xin

  ky:k init 1                             // this should be size of ifn table if imode = 0
  left:a, right:a, a3:a, a4:a pan sig, kx, ky, ifn, imode, offset

  xout left, right

endop

// simple table-lookup oscillator instrument with 2nd oscillator for envelope
// the 2nd oscillator will be played for exactly one period
instr 1

  dur:i = p3
  amp:i = p4
  freq:i = p5
  ipan:i = p6
  rvrb:i = p7
  fnum:i = p8
  envnum:i = p9
  pannum:i = p10

  env:a = poscil:a(amp, 1 / dur, envnum)  // envelope oscillator
  sig:a = poscil:a(env, freq, fnum, rnd(1))
  al:a, ar:a pans sig, ipan, pannum, 1

  ga1 = ga1 + al * rvrb
  ga2 = ga2 + ar * rvrb

  outs al / 32768, ar / 32768

endin

// Stanford Reverb
// Available from the Csound FTP site at Bath Univ.
// ftp://earth.cs.bath.ac.uk/pub/dream/documentation/orchestras+scores/reverbs/stanford
instr 99

  revfactor:i = p4
  lowpass:i = 9000
  outputscale:i = p5

  del1:i = 1237.000 / sr
  del2:i = 1381.000 / sr
  del3:i = 1607.000 / sr
  del4:i = 1777.000 / sr
  del5:i = 1949.000 / sr
  del6:i = 2063.000 / sr
  del7:i = 307.000 / sr
  del8:i = 97.000 / sr
  del9:i = 71.000 / sr
  del10:i = 53.000 / sr
  del11:i = 47.000 / sr
  del12:i = 37.000 / sr
  del13:i = 31.000 / sr

  csc1:i = 0.822 * revfactor
  csc2:i = 0.802 * revfactor
  csc3:i = 0.773 * revfactor
  csc4:i = 0.753 * revfactor
  csc5:i = 0.753 * revfactor
  csc6:i = 0.753 * revfactor

  csc7:i = 0.7 * revfactor

  comb1:a = comb(ga1, csc1, del1)
  comb2:a = comb(ga1, csc2, del2)
  comb3:a = comb(ga1, csc3, del3)
  comb4:a = comb(ga1, csc4, del4)
  comb5:a = comb(ga1, csc5, del5)
  comb6:a = comb(ga1, csc6, del6)

  comball:a = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1:a = alpass(comball, csc7, del7)
  llp2:a = alpass(llp1, csc7, del8)
  llp3:a = alpass(llp2, csc7, del9)
  low:a = tone(llp3, lowpass)
  llp4:a = alpass(low, csc7, del10)
  llp5:a = alpass(llp4, csc7, del12)
  revout1:a = llp5 * outputscale

  comb1 = comb(ga2, csc1, del1)
  comb2 = comb(ga2, csc2, del2)
  comb3 = comb(ga2, csc3, del3)
  comb4 = comb(ga2, csc4, del4)
  comb5 = comb(ga2, csc5, del5)
  comb6 = comb(ga2, csc6, del6)

  comball = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1 = alpass(comball, csc7, del7)
  llp2 = alpass(llp1, csc7, del8)
  llp3 = alpass(llp2, csc7, del9)
  low = tone(llp3, lowpass)
  llp4 = alpass(low, csc7, del10)
  llp6:a = alpass(llp4, csc7, del13)
  revout2:a = llp6 * outputscale

  outs revout1 / 32768, revout2 / 32768

  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
// Common Music output of 18-Jul-2006 14:54:17

// Septieme
// by Anthony M. Kozar Jr.
// October 2005 - July 2006
// Copyright (C) 2006, all rights reserved.

// On the web at <http://anthonykozar.net/>
// Email

// The author grants to you a license to use
// this Csound score file under the terms of the
// Creative Commons Attribution-ShareAlike License.
// If you do not accept the terms of this license,
// then you are not permitted to copy, distribute,
// perform, broadcast, or make derivative works of
// this work. Contact me if you want to license
// this work under different terms.

// To view a copy of the CC license, visit
// http://creativecommons.org/licenses/by-sa/2.0/
// or send a letter to
// Creative Commons
// 559 Nathan Abbott Way
// Stanford, California 94305, USA.

// Render with orchestra file 'Septieme.orc'

i 1  0.000  5.000 4985.565 64.000  0.500 0.500 1 2 3
i 99 0.000  36    6.000    0.500
i 1  2.556  4.670 5059.135 96.000  0.550 0.500 1 2 3
i 1  4.007  4.330 4972.033 128.000 0.600 0.500 1 2 3
i 1  8.013  5.000 5617.112 64.000  0.500 0.500 1 2 3
i 1  8.930  4.670 5658.752 96.000  0.550 0.500 1 2 3
i 1  9.888  4.330 4953.492 128.000 0.600 0.500 1 2 3
i 1  12.539 4.000 4011.014 160.000 0.800 0.500 1 2 3
i 1  15.304 4.670 4497.317 96.000  0.550 0.500 1 2 3
i 1  15.769 4.330 4087.698 128.000 0.600 0.500 1 2 3
i 1  16.026 5.000 3709.940 64.000  0.500 0.500 1 2 3
i 1  21.650 4.330 4894.496 128.000 0.600 0.500 1 2 3
i 1  21.678 4.670 3352.792 96.000  0.550 0.500 1 2 3
i 1  21.777 3.670 3286.259 224.000 0.400 0.500 1 2 3
i 1  22.962 4.000 5503.223 160.000 0.800 0.500 1 2 3
i 1  23.344 3.330 4908.778 256.000 0.300 0.500 1 2 3
i 1  24.039 5.000 5815.859 64.000  0.500 0.500 1 2 3
i 1  27.531 4.330 4854.362 128.000 0.600 0.500 1 2 3
i 1  28.052 4.670 6224.975 96.000  0.550 0.500 1 2 3
i 1  28.528 3.000 4539.500 288.000 0.200 0.500 1 2 3
i 1  29.554 3.670 6098.843 224.000 0.400 0.500 1 2 3
i 1  32.052 5.000 3864.446 64.000  0.500 0.500 1 2 3
i 1  32.582 3.330 5822.914 256.000 0.300 0.500 1 2 3
i 1  33.385 4.000 3806.717 160.000 0.800 0.500 1 2 3
i 1  33.412 4.330 5733.040 128.000 0.600 0.500 1 2 3
i 1  34.426 4.670 4117.353 96.000  0.550 0.500 1 2 3
i 1  37.331 3.670 4541.239 224.000 0.400 0.500 1 2 3
i 1  39.293 4.330 5282.733 128.000 0.600 0.500 1 2 3
i 1  40.065 5.000 4592.886 64.000  0.500 0.500 1 2 3
i 1  40.800 4.670 4715.822 96.000  0.550 0.500 1 2 3
i 1  41.820 3.330 4080.472 256.000 0.300 0.500 1 2 3
i 1  42.489 3.000 3498.096 288.000 0.200 0.500 1 2 3
i 1  43.808 4.000 5058.365 160.000 0.800 0.500 1 2 3
i 1  45.108 3.670 5074.808 224.000 0.400 0.500 1 2 3
i 1  45.174 4.330 3560.688 128.000 0.600 0.500 1 2 3
i 1  47.174 4.670 6293.917 96.000  0.550 0.500 1 2 3
i 1  48.078 5.000 4813.092 64.000  0.500 0.500 1 2 3
i 1  51.055 4.330 3306.589 128.000 0.600 0.500 1 2 3
i 1  51.058 3.330 3429.157 256.000 0.300 0.500 1 2 3
i 1  52.885 3.670 4033.741 224.000 0.400 0.500 1 2 3
i 1  53.548 4.670 4751.125 96.000  0.550 0.500 1 2 3
i 1  54.231 4.000 3820.553 160.000 0.800 0.500 1 2 3
i 1  56.091 5.000 6393.656 64.000  0.500 0.500 1 2 3
i 1  56.450 3.000 6456.435 288.000 0.200 0.500 1 2 3
i 1  56.936 4.330 4975.650 128.000 0.600 0.500 1 2 3
e
</CsScore>
</CsoundSynthesizer>
