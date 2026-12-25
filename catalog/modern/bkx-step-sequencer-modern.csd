<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-step-sequencer-modern.csd: Sixteen Steps from One Key
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)
Tab21@global:i = ftgen(21, 0, 16, -2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1)
Tab22@global:i = ftgen(22, 0, 16, -2, .5, .6, .4, .7, .3, .8, .2, .9, .1, .8, .2, .7, .3, .6, .4, .5)
Tab52@global:i = ftgen(52, 0, 256, 7, 1, 256, 0)
Tab53@global:i = ftgen(53, 0, 256, 7, 1, 200, 1, 56, 0)
Tab81@global:i = ftgen(81, 0, 16, -2, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 1, 2, 1)
Tab100@global:i = ftgen(100, 0, 16, -2, 12, 0, 13, 12, 0, 10, 0, 4, 5, 0, 10, 4, 0, 0, -2, 10)
Tab101@global:i = ftgen(101, 0, 16, -2, 12, 0, 10, 12, 0, 13, 0, 5, 4, 0, 4, 10, 0, 0, -2, 13)

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1
  num:i = p4

  pch:i = pchmidinn(p4)
  amp:i = 0.5 * p5 / 127

  vol:k init 0.5     // controller 21, 0 to 1
  cut:k init 4050    // controller 22, 100 to 8000
  dur:k init 0.5625  // controller 23, .125 to 1

  kphasor:k = phasor:k(dur)

  // note tables
  kosc:k = table:k(16 * kphasor, 100, 0, 0, 1)
  kosc = cpspch((pch - 2) + 0.24 + (kosc * 0.01))

  // accents
  kosc2:k = table:k(16 * kphasor, 81, 0, 0, 1)
  kosc2 = amp * (kosc2)

  // Envelopes
  kosc3:k = table:k(256 * 16 * kphasor, 52, 0, 0, 1)

  // generate sounds
  aosc:a = oscil:a(kosc2, kosc, 2, -1)
  aosc2:a = oscil:a(kosc2, kosc * 0.004, 2, -1)
  aosc3:a = oscil:a(kosc2, kosc * 0.996, 2, -1)
  sig:a = (aosc + aosc2 + aosc3) * 0.333 * kosc3

  // filter
  sig = butterlp(sig, cut + 50)

  // pan
  kpan:k = table:k(16 * kphasor, 21, 0, 0, 1)
  left:a = sig * (sqrt(1 - kpan))
  right:a = sig * (sqrt(kpan))
  mgate:k = linsegr:k(0, 0.01, 1, 0.01, 0)
  outs left * mgate * vol, right * mgate * vol
endin
</CsInstruments>
<CsScore>
// Pan                1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
// Accent tables      1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
// Pattern tables     1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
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
e
</CsScore>
</CsoundSynthesizer>
