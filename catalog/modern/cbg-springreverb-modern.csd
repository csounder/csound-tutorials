<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-springreverb-modern.csd: Spring Reverb
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

giFFTSizes@global:i[] = fillarray:i(512, 1024, 2048, 4096)

gSpring1@global:i = ftgen(1, 0, 1024, 9, 111, 1, 0)
gSpring2@global:i = ftgen(2, 0, 1024, 9, 131, 1, 0)
gSpring3@global:i = ftgen(3, 0, 1024, 9, 121, 1, 0)

instr 1

  Input:k init 2                          // Input
  LoCut:k init 50                         // Low cut, 20 to 2000
  HiCut:k init 7000                       // High cut, 100 to 15000
  Feedback:k init 0.68                    // Feedback, 0 to 1
  Time1:k init 0.045                      // Set 1: Time, 0.001 to 1
  Time2:k init 0.053                      // Set 2: Time, 0.001 to 1
  Time3:k init 0.083                      // Time 3, 0.001 to 1
  Active1:k init 1                        // Set 1: Active
  Active2:k init 1                        // Set 2: Active
  Active3:k init 0                        // Active 3
  DampingShape1:k init -20                // Set 1: Damping shape, -40 to 40
  DampingShape2:k init 0.8                // Set 2: Damping shape, -40 to 40
  DampingCF:k init 0.01                   // Damping cutoff frequency, 0 to 0.4
  DampingHiCut:k = 1                      // Damping high cut, 0 to 1
  DampingHiCut = 1 - DampingHiCut
  Mix:k init 0.5                          // Mix, 0 to 1
  Boing:k init 1.4                        // Boing, 0.01 to 4
  BoingShape:k init 3                     // Boing shape, -8 to 8
  Invert:k init 0                         // Invert
  iFFT:i = 512                            // FFT size affects quality. Larger values may blur transients however.
  BufSize:i = 5                           // max.delay time. Must be i-rate, sum both buffer delay and max spectral delay time

  // Adjust the graphics of the 3 springs if 'active' or 'time' controls are adjusted

  if changed:k(Time1, Active1, Boing) == 1 then
  reinit TABLE1
  endif
TABLE1:
  Amp1:i = (((i(Boing) - 0.01) / 3.99) * 0.6) + 0.2
  i_:i = ftgen(1, 0, 1024, -9, i(Time1) * 80 + 60, Amp1, 0)
  rireturn                                // expand macro for each spring
  if changed:k(Time2, Active2, Boing) == 1 then
  reinit TABLE2
  endif
TABLE2:
  Amp2:i = (((i(Boing) - 0.01) / 3.99) * 0.6) + 0.2
  i_ = ftgen(2, 0, 1024, -9, i(Time2) * 80 + 60, Amp2, 0)
  rireturn
  if changed:k(Time3, Active3, Boing) == 1 then
  reinit TABLE3
  endif
TABLE3:
  Amp3:i = (((i(Boing) - 0.01) / 3.99) * 0.6) + 0.2
  i_ = ftgen(3, 0, 1024, -9, i(Time3) * 80 + 60, Amp3, 0)
  rireturn

  aL:a = diskin2:a("fox.wav", 1, 0, 1)    // the live input
  aR:a = aL
  if Input == 2 then                      // input option 2: sum left and right input channels
  aL = sum:a(aL, aR)
  endif

  aL = buthp(aL, LoCut)                   // low cut input filter
  aL = butlp(aL, HiCut)                   // high cut input filter

  if Input == 3 then                      // if input option 3 is chosen (Dual stereo), filter the right input channel also
  aR = buthp(aR, LoCut)
  aR = butlp(aR, HiCut)
  endif

  // spectral smearing envelopes (boing)
  if changed:k(Boing, BoingShape, Invert) == 1 then
  reinit REBUILD_TAB
  endif
REBUILD_TAB:
  ftamps:i = ftgen(12, 0, iFFT, -16, i(Boing) * i(Invert), iFFT, i(BoingShape), i(Boing) * (1 - i(Invert))) // amplitudes delay table
  ftfrqs:i = ftgen(13, 0, iFFT, -16, i(Boing) * i(Invert), iFFT, i(BoingShape), i(Boing) * (1 - i(Invert))) // frequencies delay table

  rireturn

  // filter envelope, 'mask' (iteratively applied within the feedback loop)
  if changed(DampingShape1, DampingShape2, DampingCF, DampingHiCut) == 1 then // if these controls are changed (i.e. they are i-rate controls)
  reinit SET_MASK_FUNCTION                // force a reinitialisation from the given label
  endif
SET_MASK_FUNCTION:                        // reinit from here
  MaskTabSize:i = iFFT / 2 + 1            // size of table (in points)
  id1:i = limit:i(MaskTabSize * i(DampingCF), 1, MaskTabSize) // duration of first segment - low cut (in points)
  id3:i = limit:i(MaskTabSize * i(DampingHiCut), 1, MaskTabSize) // duration of third segment - high cut (in points)
  id2:i = MaskTabSize - id1 - id3         // duration of second segment (in points)
  Mask:i = ftgen(11, 0, iFFT / 2 + 1, 16, 0, id1, i(DampingShape1), 1, id2, i(DampingShape2), 0) // masking table

  rireturn

  fanalL:f = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)
  fFB1L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn1L:f = pvsmix(fanalL, fFB1L)
  handle1L:i, Ptr1L:k pvsbuffer fDelIn1L, BufSize
  fSmear1L:f = pvsbufread2(Ptr1L - Time1, handle1L, ftamps, ftfrqs)
  fMask1L:f = pvsmaska(fSmear1L, Mask, 1)
  fFB1L = pvsgain(fMask1L, Feedback)
  fSpring1L:f = pvsgain(fMask1L, Active1)
  fanalL = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)
  fFB2L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn2L:f = pvsmix(fanalL, fFB2L)
  handle2L:i, Ptr2L:k pvsbuffer fDelIn2L, BufSize
  fSmear2L:f = pvsbufread2(Ptr2L - Time2, handle2L, ftamps, ftfrqs)
  fMask2L:f = pvsmaska(fSmear2L, Mask, 1)
  fFB2L = pvsgain(fMask2L, Feedback)
  fSpring2L:f = pvsgain(fMask2L, Active2)
  fanalL = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)
  fFB3L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn3L:f = pvsmix(fanalL, fFB3L)
  handle3L:i, Ptr3L:k pvsbuffer fDelIn3L, BufSize
  fSmear3L:f = pvsbufread2(Ptr3L - Time3, handle3L, ftamps, ftfrqs)
  fMask3L:f = pvsmaska(fSmear3L, Mask, 1)
  fFB3L = pvsgain(fMask3L, Feedback)
  fSpring3L:f = pvsgain(fMask3L, Active3)

  // mix left channel signals
  fMixL:f = pvsmix(fSpring1L, fSpring2L)  // mix masked outputs (1st delay iteration will be filtered)
  fMixAllL:f = pvsmix(fMixL, fSpring3L)   // mix masked outputs
  wetL:a = pvsynth(fMixAllL)              // resynthesise into an audio signal
  mixL:a = ntrpol:a(aL, wetL, Mix)        // dry/wet mix

  if Input != 3 then                      // if dual stereo has *not* been selected (option 1 or 2)
  outs mixL * 0.82, mixL * 0.82
  else                                    // otherwise must be dual stereo
  fanalR:f = pvsanal(aR, iFFT, iFFT / 4, iFFT, 1)
  fFB1R:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn1R:f = pvsmix(fanalR, fFB1R)
  handle1R:i, Ptr1R:k pvsbuffer fDelIn1R, BufSize
  fSmear1R:f = pvsbufread2(Ptr1R - Time1, handle1R, ftamps, ftfrqs)
  fMask1R:f = pvsmaska(fSmear1R, Mask, 1)
  fFB1R = pvsgain(fMask1R, Feedback)
  fSpring1R:f = pvsgain(fMask1R, Active1)
  fanalR = pvsanal(aR, iFFT, iFFT / 4, iFFT, 1)
  fFB2R:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn2R:f = pvsmix(fanalR, fFB2R)
  handle2R:i, Ptr2R:k pvsbuffer fDelIn2R, BufSize
  fSmear2R:f = pvsbufread2(Ptr2R - Time2, handle2R, ftamps, ftfrqs)
  fMask2R:f = pvsmaska(fSmear2R, Mask, 1)
  fFB2R = pvsgain(fMask2R, Feedback)
  fSpring2R:f = pvsgain(fMask2R, Active2)
  fanalR = pvsanal(aR, iFFT, iFFT / 4, iFFT, 1)
  fFB3R:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fDelIn3R:f = pvsmix(fanalR, fFB3R)
  handle3R:i, Ptr3R:k pvsbuffer fDelIn3R, BufSize
  fSmear3R:f = pvsbufread2(Ptr3R - Time3, handle3R, ftamps, ftfrqs)
  fMask3R:f = pvsmaska(fSmear3R, Mask, 1)
  fFB3R = pvsgain(fMask3R, Feedback)
  fSpring3R:f = pvsgain(fMask3R, Active3)

  // mix right channel signals
  fMixR:f = pvsmix(fSpring1R, fSpring2R)  // mix masked outputs (1st delay iteration will be filtered)
  fMixAllR:f = pvsmix(fMixR, fSpring3R)   // mix masked outputs
  wetR:a = pvsynth(fMixAllR)              // resynthesise into an audio signal
  mixR:a = ntrpol:a(aR, wetR, Mix)        // dry/wet mix
  outs mixL * 0.82, mixR * 0.82

  endif

  Vib:k = rms(mixL + mixR)
  Vib1:k = limit:k((gauss:k(10) * Vib^0.25) - 1, 0, 10)
  Vib2:k = limit:k((gauss:k(10) * Vib^0.25) - 1, 0, 10)
  Vib3:k = limit:k((gauss:k(10) * Vib^0.25) - 1, 0, 10)

endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
