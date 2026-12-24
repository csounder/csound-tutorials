<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-machine-language-modern.csd: Machine Language
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 9, 1, 1, 270)
Tab2@global:i = ftgen(2, 0, 262144, -1, "machine.wav", 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 1024, -5, 500, 512, 2000, 512, 500)
Tab5@global:i = ftgen(5, 0, 1024, -5, 200, 200, 1500, 56, 200, 200, 1500, 56, 200, 200, 1500, 56, 200, 200, 1500, 56, 200)
Tab6@global:i = ftgen(6, 0, 1024, -5, 1500, 512, 300, 512, 1500)

// Machine Language
// by Hans Mikelson March 2000

// Machine language
instr 12

  dur:i = p3
  amp:i = p4
  fqc:i = p5
  aph:i = p6 * sr  // Amplitude of the phasor in seconds converted to samples
  itab:i = p7
  ftab:i = p8
  ofst:i = p9 * sr
  panl:i = sqrt(p10)
  panr:i = sqrt(1 - p10)
  rez:i = p11
  smth:i = 2

  fph:i = sr / aph

  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fco:k = oscil:k(1, 1 / dur, ftab)

  phas1:a = phasor:a(fph)
  phas2:a = phasor:a(fph, 0.5)

  shft1:a = table3:a(fqc * aph * phas1 + ofst, itab)
  shft2:a = table3:a(fqc * aph * phas2 + ofst, itab)

  dclk1:k = oscil:k(1, fph, 1)
  dclk2:k = oscil:k(1, fph, 1, 0.5)

  dclk1 = (tanh(dclk1 * smth) + 1) * 0.5
  dclk2 = (tanh(dclk2 * smth) + 1) * 0.5

  aout:a = rezzy(shft1 * dclk1 + shft2 * dclk2, fco, rez)
  out2:a = butterbp(shft1 * dclk1 + shft2 * dclk2, fco * 1.333, fco / rez * 5)

  outs (aout + out2) * amp * dclk * panl, (aout + out2) * amp * dclk * panr

endin
</CsInstruments>
<CsScore>
// Machine Language
// Coded by Hans Mikelson

//   Sta Dur Amp Pitch SampSeg Table FcoTable Offset Pan Q
i 12 0   16  1.5 1     .063    2     4        0.230  0.0 10
i 12 0   16  1.5 1     .062    2     4        0.230  0.0 10
i 12 0   16  .5  .7    .235    2     5        1.023  1.0 5
i 12 0   16  .5  .7    .143    2     5        2.100  1.0 30
i 12 0   16  1   .5    .222    2     4        2.800  0.5 20
i 12 0   16  1   .5    .228    2     4        2.800  0.5 20
i 12 0   16  1   2     .328    2     4        3.220  0.7 40
</CsScore>
</CsoundSynthesizer>
