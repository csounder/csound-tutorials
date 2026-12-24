<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tubeamp2-modern.csd: Tube Amplifier, Harmonics Added
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 6144, 1, 2048, -1)

instr 1
  setksmps 1

  amp1i:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  fqc:i = cpspch(p5)
  tabl1:i = p6
  ik1:i = 1500
  ik2:i = 1600
  ik3:i = 1400

  osc1i:a = oscil:a(amp1i, fqc, tabl1)
  rms1:k = rms(osc1i)
  amp1:k = amp1i - exp(rms1 / ik1)
  osc1:a = oscil:a(amp1, fqc, tabl1)

  amp2i:k = exp(rms1 / ik1)
  osc2i:a = oscil:a(amp2i, fqc * 2, tabl1)
  rms2:k = rms(osc2i)
  amp2:k = amp2i - exp(rms2 / ik2)
  osc2:a = oscil:a(amp2, fqc * 2, tabl1)

  amp3i:k = exp(rms2 / ik2)
  osc3i:a = oscil:a(amp3i, fqc * 3, tabl1)
  rms3:k = rms(osc3i)
  amp3:k = amp3i - exp(rms3 / ik3)
  osc3:a = oscil:a(amp3, fqc * 3, tabl1)

  outs (osc1 + osc2 + osc3) / 9362, osc2 / 9362

endin

instr 2
  setksmps 1

  amp1i:k = linseg:k(0, 0.1, p4, p3 - 0.11, p4, 0.01, 0)
  fqc:i = cpspch(p5)
  tabl1:i = p6
  ik1:i = 400
  ik2:i = 400
  ik3:i = 1800

  osc1i:a = pluck(amp1i, fqc, fqc, tabl1, 1)
  rms1:k = rms(osc1i)
  amp1:k = amp1i - exp(rms1 / ik1)
  osc1:a = pluck(amp1, fqc, fqc, tabl1, 1)

  amp2i:k = exp(rms1 / ik1)
  osc2i:a = pluck(amp2i, fqc * 2, fqc * 2, tabl1, 1)
  rms2:k = rms(osc2i)
  amp2:k = amp2i - exp(rms2 / ik2)
  osc2:a = pluck(amp2, fqc * 2, fqc * 2, tabl1, 1)

  amp3i:k = exp(rms2 / ik2)
  osc3i:a = pluck(amp3i, fqc * 3, fqc * 3, tabl1, 1)
  rms3:k = rms(osc3i)
  amp3:k = amp3i - exp(rms3 / ik3)
  osc3:a = pluck(amp3, fqc * 3, fqc * 3, tabl1, 1)

  outs osc2 / 9362, osc3 / 9362

endin
</CsInstruments>
<CsScore>
// SINE WAVE

// TRIANGLE WAVE

i 2 0  1 20000 8.00 0
i 2 .5 1 20000 8.05 0
</CsScore>
</CsoundSynthesizer>
