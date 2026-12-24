<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-subtract2-modern.csd: Subtraction with Pan
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// subtract2.orc

instr 1

  // p4 pitch class
  // p5 amplitude
  // p6 maximum cutoff frequency (start of sound)
  // p7 ending cutoff freqency (end of sound)
  // p8 pan location,  0 = left, .5 = center, 1 = right

  note:i = cpspch(p4)
  amp:i = p5 / 5
  maxcut:i = p6 / 22050
  ipan:i = p8

  // amp       pitch class         func. number
  saw1:a = oscili:a(amp, note, 1)
  saw2:a = oscili:a(amp, note * 0.99, 1)
  saw3:a = oscili:a(amp, note * 0.995, 1)
  saw4:a = oscili:a(amp, note * 1.005, 1)
  saw5:a = oscili:a(amp, note * 1.001, 1)

  mix:a = saw1 + saw2 + saw3 + saw4 + saw5

  sweep:k = expseg:k(20, 0.1, 22050 * maxcut, 0.16, 2000 * maxcut, (p3 - 0.26) * 0.7, 200, (p3 - 0.26) * 0.3, p7)
  filt:a = reson(mix, 0, sweep, 1)
  pole:a = reson(filt, 0, sweep, 1)

  outs pole * (1 - ipan), pole * ipan
endin
</CsInstruments>
<CsScore>
// SUBTRACT2.SCO
// P4 PITCH CLASS
// P5 AMPLITUDE
// P6 maximum cutoff frequency (start of sound)
// P7 ending cutoff freqency (end of sound)
// P8 pan location, 0 = left, .5 = center, 1 = right

f 1 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

i 1 0 3 7 .977 22050 100 0
i 1 3 3 7 .977 22050 100 .5
i 1 6 3 7 .977 22050 100 1
e
</CsScore>
</CsoundSynthesizer>
