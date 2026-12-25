<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-voc-brass-modern.csd: A Brass that Talks
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 270, 390, 530, 660, 730, 570, 440, 300, 640, 490)
Tab3@global:i = ftgen(3, 0, 16, -2, 1990, 1840, 1720, 1090, 1840, 1020, 870, 1190, 1350)
Tab4@global:i = ftgen(4, 0, 16, -2, 3010, 2550, 2480, 2410, 2440, 2410, 2240, 2240, 2390, 1690)
Tab5@global:i = ftgen(5, 0, 512, 10, 1, .5, .25, .125, .0625, .03125, .015625, .0078125)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  lookvol:i = 1
  ip7:i = 12
  val1:i = table:i(lookvol, 2)
  val2:i = table:i(lookvol, 3)
  val3:i = table:i(lookvol, 4)
  ipitch:i = cpsmidinn(p4)
  seg:a = linseg:a(0, 10 / 2, 10, 10, 0)
  sig1:a = buzz(10000, ipitch + seg, (sr / 2 / ipitch), 1)
  sig2:a = oscili:a(10000, ipitch + seg, 1)
  sig:a = sig1 + sig2
  filt1:a = reson(sig, val1, val1 / ip7, 1)
  filt2:a = reson(sig, val2, val2 / ip7, 1)
  filt3:a = reson(sig, val3, val3 / ip7, 1)
  filt4:a = reson(filt1, val1, val1 / ip7, 1)
  filt5:a = reson(filt2, val2, val2 / ip7, 1)
  filt6:a = reson(filt3, val3, val3 / ip7, 1)
  filt7:a = reson(filt4, val1, val1 / ip7, 1)
  filt8:a = reson(filt5, val2, val2 / ip7, 1)
  filt9:a = reson(filt6, val3, val3 / ip7, 1)
  outsig:a = filt7 + filt8 + filt9
  sigout:a = balance(outsig, sig2)
  sigenv:a = linen:a(sigout, 0.2, 10, 0.2)
  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0, 0.5, 0.01)
  outs (sigenv * gate) / 42556, (sigenv * gate) / 42556
endin

instr 2
  ipitch:i = cpsmidinn(p4)
  saw:a = oscili:a(8000, ipitch, 6)
  sweep:k = expseg:k(20, 0.070, 22050, 0.3, 2000, 3, 200, 2, 100)
  filt:a = reson(saw, 0, sweep, 1)
  pole:a = reson(filt, 0, sweep, 1)

  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0, 0.5, 0.01)
  outs (pole * gate) / 42556, (pole * gate) / 42556
endin
</CsInstruments>
<CsScore>
f 6 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
