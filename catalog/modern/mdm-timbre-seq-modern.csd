<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-timbre-seq-modern.csd: A New Wave for Each Note
// Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1, .5, .333, .25, .2, .125, .0625, .03, .01, .005)
Tab2@global:i = ftgen(2, 0, 128, 10, 1, 0, .6, 0, .3, 0, .2)  // AUDIO FUNCTION
Tab3@global:i = ftgen(3, 0, 128, 10, 0, 0, 0, 1, 1, 1)  // AUDIO FUNCTION
Tab4@global:i = ftgen(4, 0, 128, 10, 1, .5, .2, .1, .05, .02)  // AUDIO FUNCTION
Tab5@global:i = ftgen(5, 0, 128, 10, 1, 0, .2, 0, .1)  // AUDIO FUNCTION
Tab6@global:i = ftgen(6, 0, 128, 10, 1, 1)
Tab7@global:i = ftgen(7, 0, 128, 10, 0, 0, 1, 0, 1, 1)  // AUDIO FUNCTION
Tab8@global:i = ftgen(8, 0, 128, 10, 0, 0, 0, 1, 1, 1)  // AUDIO FUNCTION
Tab9@global:i = ftgen(9, 0, 128, 10, 0, 1, 0, .5, .4)  // AUDIO FUNCTION
Tab10@global:i = ftgen(10, 0, 128, 10, 1, 0, 0, 0, 0, .3, .1)  // AUDIO FUNCTION

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  cps:i = cpsmidinn(p4)
  vol:i = 0.183                                           // controller 7, 500 to 10000
  iamp:i = vol * p5 / 127
  ifn:i = rnd(9.5) + 1
  ipan:i = rnd(1.1) * 0.9
  atk:i = rnd(0.02) + 0.003
  detune:i = 0                                            // controller 1, 0 to 50
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp * 0.2, 10, iamp * 0.2, atk * 8, 0) // **use relase < 7 secs
  amp:a = interp(kmp)
  a1:a = oscili:a(amp, cps, ifn)
  a2:a = oscili:a(amp, cps * (1 + 0.0017 * detune), ifn)
  a3:a = oscili:a(amp, cps * (1 + 0.003 * detune), ifn)
  a4:a = oscili:a(amp, cps * (1 + 0.00441 * detune), ifn)
  a5:a = a1 + a2 + a3 + a4
  outs a5 * ipan, a5 * (1 - ipan)

endin
</CsInstruments>
<CsScore>
// F1 0 1048576 10 1 0 1 0 1 0 1 ; audio function
// f1 0 1048576 10 1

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
