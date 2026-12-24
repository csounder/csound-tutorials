<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-sixteen-joaquin-modern.csd: Sixteen Steps, Written Out
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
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

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  num:i = p4
  pch:i = pchmidinn(p4)
  dur:i = 8                         // controller 1, 8 to 1

  kt:k = 16 / dur                   // note envelope time

  // [note tables]
  kosc:k = oscil1(0, 1, dur, 100)   // cycles through note table in steps
  kosc = cpspch((pch - 2) + 0.24 + (kosc * 0.01)) // converts to frequency

  // [accents]
  osc2:k = oscil1(0, 1, dur, 81)    // cycles through accent table
  osc2 = 5000 * (osc2)              // accents note amplitude values

  // [envelopes]
  osc3:k = oscil:k(1, kt, 53)       // creates a hybrid envelope table
  // with an oscillator, causing
  // the envelope to cycle 16 times
  // per idur

  // [generate sounds]
  aosc:a = oscil:a(osc2, kosc, 2, -1) // generates detuned step notes
  // aosc2    oscil     kosc2, kosc * .004, 2, -1
  // aosc3    oscil     kosc2, kosc * .996, 2, -1

  // asig     =         (aosc+aosc2+aosc3)*.333*kosc3           ;MIXES SOURCES AND APPLIES
  sig:a = aosc                      // envelope/oscillator to
  // amplitude
  // [filter]
  // kosc5     oscil     .9, kt, 53                              ;FILTER AMPLITUDE ENVELOPE
  // kosc5     =         kosc5 + .1                              ;SCALES ENVELOPE/OSCILLATOR

  sig = butterlp(sig, 5000)         // envelope/oscillator & low pass

  // [pan]
  nin:k = oscil1(0, 1, dur, 22)     // grabs values from pan table
  left:a = sig * (sqrt(1 - nin))    // equal power pan
  right:a = sig * (sqrt(nin))       // equal power pan
  outs left / 39010, right / 39010  // outs the signals

endin
</CsInstruments>
<CsScore>
// Pan                1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16

//  [accent tables]         1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16

//  [pattern tables]            1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16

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
