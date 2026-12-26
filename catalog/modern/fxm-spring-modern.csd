<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-spring-modern.csd: Spring Reverb
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

giFFTSizes@global:i[] = fillarray:i(512, 1024, 2048, 4096)

gSpring1@global:i = ftgen(1, 0, 1024, 9, 111, 1, 0)
gSpring2@global:i = ftgen(2, 0, 1024, 9, 131, 1, 0)
gSpring3@global:i = ftgen(3, 0, 1024, 9, 121, 1, 0)

instr 1
  Input:k init 2                                          // Input
  LoCut:k init 50                                         // Low cut, 20 to 2000
  HiCut:k init 7000                                       // High cut, 100 to 15000
  Feedback:k init 0.68                                    // Feedback, 0 to 1
  Time1:k init 0.045                                      // Set 1: Time, 0.001 to 1
  Time2:k init 0.053                                      // Set 2: Time, 0.001 to 1
  Time3:k init 0.083                                      // Time 3, 0.001 to 1
  Active1:k init 1                                        // Set 1: Active
  Active2:k init 1                                        // Set 2: Active
  Active3:k init 0                                        // Active 3
  DampingShape1:k init -20                                // Set 1: Damping shape, -40 to 40
  DampingShape2:k init 0.8                                // Set 2: Damping shape, -40 to 40
  DampingCF:k init 0.01                                   // Damping cutoff frequency, 0 to 0.4
  DampingHiCut:k = 1                                      // Damping high cut, 0 to 1
  DampingHiCut = 1 - DampingHiCut
  Mix:k init 0.5                                          // Mix, 0 to 1
  Boing:k init 1.4                                        // Boing, 0.01 to 4
  BoingShape:k init 3                                     // Boing shape, -8 to 8
  Invert:k init 0                                         // Invert
  iFFT:i = 512                                            // FFT size affects quality. Larger values may blur transients however.
  BufSize:i = 5                                           // max.delay time. Must be i-rate, sum both buffer delay and max spectral delay time

  aL:a = diskin2:a("fox.wav", 1, 0, 1)                    // the live input
  aR:a = aL
  if Input == 2 then                                      // input option 2: sum left and right input channels
  aL = sum:a(aL, aR)
  endif

  aL = buthp(aL, LoCut)                                   // low cut input filter
  aL = butlp(aL, HiCut)                                   // high cut input filter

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
  reinit SET_MASK_FUNCTION                                // force a reinitialisation from the given label
  endif
SET_MASK_FUNCTION:                                        // reinit from here
  MaskTabSize:i = iFFT / 2 + 1                            // size of table (in points)
  id1:i = limit:i(MaskTabSize * i(DampingCF), 1, MaskTabSize) // duration of first segment - low cut (in points)
  id3:i = limit:i(MaskTabSize * i(DampingHiCut), 1, MaskTabSize) // duration of third segment - high cut (in points)
  id2:i = MaskTabSize - id1 - id3                         // duration of second segment (in points)
  Mask:i = ftgen(11, 0, iFFT / 2 + 1, 16, 0, id1, i(DampingShape1), 1, id2, i(DampingShape2), 0) // masking table
  rireturn

  // three springs, each with its own delay time
  fanalL:f = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)         // analyse signal (left channel)
  fFB1L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)              // initialise feedback signal
  fDelIn1L:f = pvsmix(fanalL, fFB1L)                      // mix input with feedback signal
  handle1L:i, Ptr1L:k pvsbuffer fDelIn1L, BufSize         // write into PV buffer
  fSmear1L:f = pvsbufread2(Ptr1L - Time1, handle1L, ftamps, ftfrqs) // read from buffer (with delay)
  fMask1L:f = pvsmaska(fSmear1L, Mask, 1)                 // apply spectral mask
  fFB1L = pvsgain(fMask1L, Feedback)                      // create feedback signal for next pass by applying gain to the output
  fSpring1L:f = pvsgain(fMask1L, Active1)                 // apply on/off switch for this spring

  fFB2L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)              // initialise feedback signal
  fDelIn2L:f = pvsmix(fanalL, fFB2L)                      // mix input with feedback signal
  handle2L:i, Ptr2L:k pvsbuffer fDelIn2L, BufSize         // write into PV buffer
  fSmear2L:f = pvsbufread2(Ptr2L - Time2, handle2L, ftamps, ftfrqs) // read from buffer (with delay)
  fMask2L:f = pvsmaska(fSmear2L, Mask, 1)                 // apply spectral mask
  fFB2L = pvsgain(fMask2L, Feedback)                      // create feedback signal for next pass by applying gain to the output
  fSpring2L:f = pvsgain(fMask2L, Active2)                 // apply on/off switch for this spring

  fFB3L:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)              // initialise feedback signal
  fDelIn3L:f = pvsmix(fanalL, fFB3L)                      // mix input with feedback signal
  handle3L:i, Ptr3L:k pvsbuffer fDelIn3L, BufSize         // write into PV buffer
  fSmear3L:f = pvsbufread2(Ptr3L - Time3, handle3L, ftamps, ftfrqs) // read from buffer (with delay)
  fMask3L:f = pvsmaska(fSmear3L, Mask, 1)                 // apply spectral mask
  fFB3L = pvsgain(fMask3L, Feedback)                      // create feedback signal for next pass by applying gain to the output
  fSpring3L:f = pvsgain(fMask3L, Active3)                 // apply on/off switch for this spring
  // mix left channel signals
  fMixL:f = pvsmix(fSpring1L, fSpring2L)                  // mix masked outputs (1st delay iteration will be filtered)
  fMixAllL:f = pvsmix(fMixL, fSpring3L)                   // mix masked outputs
  wetL:a = pvsynth(fMixAllL)                              // resynthesise into an audio signal
  mixL:a = ntrpol:a(aL, wetL, Mix)                        // dry/wet mix

  outs mixL * 0.82, mixL * 0.82
endin
</CsInstruments>
<CsScore>
i 1 0 30  // play for 1 week
</CsScore>
</CsoundSynthesizer>
