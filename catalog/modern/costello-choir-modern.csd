<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-choir-modern.csd: Soprano and Tenor Choir
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, .25)

gtenor@global:a init 0
gsoprano@global:a init 0
greverb@global:a init 0

instr 19            // pulse wave source for tenor voices.
  // octave lower than soprano.

  dur:i = p3
  amp:i = p4
  freq:i = p5 * 0.5

  harms:i = (sr * 0.4) / freq

  sig:a = gbuzz(1, freq, harms, 1, 0.9, 2)
  env:k = linseg:k(0, 0.1, amp, dur - 0.2, amp, 0.1, 0)
  aout:a = env * sig
  gtenor = gtenor + aout

endin

instr 20            // pulse wave source for soprano voices.

  dur:i = p3
  amp:i = p4
  freq:i = p5

  harms:i = (sr * 0.4) / freq

  sig:a = gbuzz(1, freq, harms, 1, 0.8, 2)
  env:k = linseg:k(0, 0.1, amp, dur - 0.2, amp, 0.1, 0)
  aout:a = env * sig
  gsoprano = gsoprano + aout

endin

instr 21            // global animator/formants for soprano

  dur:i = p3
  vib1:i = p4
  vib2:i = p5
  vibtime:i = p6

  vib:k = linseg:k(vib1, vibtime, vib1, dur, vib2)
  // four independent lfos for vibrato, based on arp omni
  // phaser section.
  time1:k = oscili:k(0.0012 * vib, 4, 1)
  time2:k = oscili:k(0.0009 * vib, 5, 1)
  time3:k = oscili:k(0.00087 * vib, 6.3, 1)
  time4:k = oscili:k(0.0011 * vib, 4.4, 1)

  // each LFO modulates a seperate deltapi delay line.
  dummy:a delayr 0.015
  sig1:a = deltapi(time1 + 0.009)
  sig2:a = deltapi(time2 + 0.009)
  sig3:a = deltapi(time3 + 0.009)
  sig4:a = deltapi(time4 + 0.009)
  delayw gsoprano

  // the four delay lines are summed together.
  aout:a = (sig1 + sig2 + sig3 + sig4) * 0.25

  // bandpass filters, set to produce formants for
  // the soprano "ah" sound.
  filt1:a = reson(aout, 800, 80, 1)
  filt2:a = resonz(aout, 1150, 90, 1)
  filt3:a = resonz(aout, 2900, 120, 1)
  filt4:a = resonz(aout, 3900, 130, 1)
  filt5:a = resonz(aout, 4950, 140, 1)

  // outputs of filters scaled to correspond to relative
  // amplitudes of formants in vocal sound.
  out2:a = (filt1 + 0.5 * filt2 + 0.1 * filt3 + 0.3 * filt4 + 0.05 * filt5)

  // part of output sent to reverb.
  greverb = greverb + 0.47 * out2

  outs out2, out2

  gsoprano = 0

endin

instr 22            // global animator/formants for tenor

  dur:i = p3
  vib1:i = p4
  vib2:i = p5
  vibtime:i = p6

  vib:k = linseg:k(vib1, vibtime, vib1, dur, vib2)
  // four independent lfos for vibrato, based on arp omni
  // phaser section.
  time1:k = oscili:k(0.0012 * vib, 4.2, 1)
  time2:k = oscili:k(0.0009 * vib, 5.3, 1)
  time3:k = oscili:k(0.00087 * vib, 6.1, 1)
  time4:k = oscili:k(0.0011 * vib, 3.9, 1)

  // each LFO modulates a seperate deltapi delay line.
  dummy:a delayr 0.015
  sig1:a = deltapi(time1 + 0.009)
  sig2:a = deltapi(time2 + 0.009)
  sig3:a = deltapi(time3 + 0.009)
  sig4:a = deltapi(time4 + 0.009)
  delayw gtenor

  // the four delay lines are summed together.
  aout:a = (sig1 + sig2 + sig3 + sig4) * 0.25

  // bandpass filters, set to produce formants for
  // the soprano "ah" sound.
  filt1:a = reson(aout, 650, 80, 1)
  filt2:a = resonz(aout, 1080, 90, 1)
  filt3:a = resonz(aout, 2650, 120, 1)
  filt4:a = resonz(aout, 2900, 130, 1)
  filt5:a = resonz(aout, 3250, 140, 1)
  out2:a = (filt1 + 0.5 * filt2 + 0.44 * filt3 + 0.4 * filt4 + 0.1 * filt5)

  // outputs of filters scaled to correspond to relative
  // amplitudes of formants in vocal sound.
  greverb = greverb + 0.47 * out2

  // part of output sent to reverb.
  outs out2, out2

  gtenor = 0

endin

instr 99            // feedback delay network reverb, based on work
  // of stautner & puckette.

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0

  igain:i = p4 * 0.70710678117 // gain of reverb
  pitchmod:i = p5   // amount of random pitch mod, between 0 and 1
  delaytime:i = p6  // controls overall length of delay lines
  filt:i = p7       // controls cutoff of lowpass filters at outputs of delay lines
  freq:i = p8       // controls frequency of random noise

  kgain:k = linseg:k(0.94, 66, 0.94, 2, 1, p3 - 68, 1)
  k1:k = randi:k(0.001, 3.1 * freq, 0.06)
  k2:k = randi:k(0.0011, 3.5 * freq, 0.9)
  k3:k = randi:k(0.0017, 1.11 * freq, 0.7)
  k4:k = randi:k(0.0006, 3.973 * freq, 0.3)

  tap:a = multitap(greverb, 0.00043, 0.0215, 0.00268, 0.0298, 0.00485, 0.0572, 0.00595, 0.0708, 0.00741, 0.0797, 0.0142, 0.134, 0.0217, 0.181, 0.0272, 0.192, 0.0379, 0.346, 0.0841, 0.504)

  dum1:a delayr 0.072
  del1:a = deltapi(0.0663 * delaytime + k1 * pitchmod)
  delayw greverb + filt2 + filt3

  dum2:a delayr 0.082
  del2:a = deltapi(0.0753 * delaytime + k2 * pitchmod)
  delayw greverb - filt1 - filt4

  dum3:a delayr 0.095
  del3:a = deltapi(0.0882 * delaytime + k3 * pitchmod)
  delayw greverb + filt1 - filt4

  dum4:a delayr 0.11
  del4:a = deltapi(0.0971 * delaytime + k4 * pitchmod)
  delayw greverb + filt2 - filt3

  filt1 = tone(del1 * igain, filt)
  filt2 = tone(del2 * igain, filt)
  filt3 = tone(del3 * igain, filt)
  filt4 = tone(del4 * igain, filt)

  outs filt1 + filt4 + tap, filt2 + filt3 + tap

  greverb = 0

endin
</CsInstruments>
<CsScore>
i 21 0 20 1   10  15
i 22 0 20 1   10  20
i 99 0 26 .95 1.5 1  9000 1

// SOPRANO VOICES
i 20 0  4   .183 440
i 20 0  4   .183 550
i 20 4  2   .183 493
i 20 4  2   .183 660
i 20 4  2.5 .183 330
i 20 6  4   .183 440
i 20 6  4   .183 550
i 20 10 2   .183 493
i 20 10 2   .183 586
i 20 12 4   .183 440
i 20 12 4   .183 550

// TENOR VOICES
i 19 0  4   .0916 440
i 19 0  4   .0916 550
i 19 4  2   .0916 493
i 19 4  2   .0916 660
i 19 4  2.5 .0916 330
i 19 6  4   .0916 440
i 19 6  4   .0916 550
i 19 10 2   .0916 493
i 19 10 2   .0916 586
i 19 12 4   .0916 440
i 19 12 4   .0916 550

e
</CsScore>
</CsoundSynthesizer>
