<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-pvscale-modern.csd: Pitch Shift in the Spectrum
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by host

// Iain McCurdy
// http://iainmccurdy.org/csound.html
// Pitch shifting effect using pvs scale opcode.

// FFT attribute tables
gFFTsizes@global:i = ftgen(0, 0, 8, -2, 64, 128, 256, 512, 1024, 2048, 4096, 8192)

opcode pvscale_module(ain:a, kscale:k, formants:k, feedback:k, FB_mode:k, kmix:k, lev:k, FFTsize:i):a
  if (FB_mode == 0) then
  f_FB:f = pvsinit(FFTsize, FFTsize / 4, FFTsize, 1, 0) // initialise feedback fsig
  f_anal:f = pvsanal(ain, FFTsize, FFTsize / 4, FFTsize, 1) // analyse audio input signal and output an fsig
  f_mix:f = pvsmix(f_anal, f_FB)                     // mix audio input with feedback signal
  f_scale:f = pvscale(f_mix, kscale)                 // rescale frequencies
  f_FB = pvsgain(f_scale, feedback)                  // create feedback f-signal for next pass
  aout:a = pvsynth(f_scale)                          // resynthesize the f-signal as an audio signal
  else
  aFB:a init 0
  f_anal = pvsanal(ain + aFB, FFTsize, FFTsize / 4, FFTsize, 1) // analyse audio input signal and output an fsig
  f_scale = pvscale(f_anal, kscale, formants - 1)    // rescale frequencies
  aout = pvsynth(f_scale)                            // resynthesize the f-signal as an audio signal
  aFB = aout * feedback
  endif
  amix:a = ntrpol:a(ain, aout, kmix)                 // create dry/wet mix
  xout amix * lev
endop

opcode pvscale_module_iter, a, akkikkip
  ain:a, kscale:k, formants:k, Iter:i, FB_mode:k, porttime:k, FFTsize:i, iCount:i xin
  aout:a, mix:a init 0
  f_anal:f = pvsanal(ain, FFTsize, FFTsize / 4, FFTsize, 1) // analyse audio input signal and output an fsig
  scaleL:k = portk(kscale^iCount, porttime)
  f_scale:f = pvscale(f_anal, scaleL, formants - 1)  // rescale frequencies
  aout = pvsynth(f_scale)
  if iCount < Iter then
  mix = pvscale_module_iter(ain, kscale, formants, Iter, FB_mode, porttime, FFTsize, iCount + 1)
  endif
  // resynthesize the f-signal as an audio signal
  xout aout + mix
endop

instr 1
  // gui widgets showing and hiding for interval definition controls
  IntervalMode:k init 1                              // Interval, 1 to 2: Semitone | Ratio
  if changed(IntervalMode) == 1 then
  if IntervalMode == 1 then

  else

  endif
  endif

  // gui widgets showing and hiding for feedback controls
  FB_mode:k init 1                                   // FB mode
  if changed(FB_mode) == 1 then
  if FB_mode == 3 then

  else

  endif
  endif

  inL:a = diskin2:a("fox.wav", 1, 0, 1)              // the live input
  inR:a = inL
  // ainL,ainR    diskin2    "SynthPad.wav",1,0,1
  // ainL    vco2    0.3,300,4,0.5
  inR = inL
  mix:k init 0.5                                     // Mix, 0 to 1
  kFB:k init 0                                       // Feedback, 0 to 0.99
  Iter:k init 1                                      // Iter, 1 to 10
  formants:k init 1                                  // Formants, 1 to 3: Ignore | Keep 1 | Keep 2

  // set FFT attributes
  kFFTsize:k init 6                                  // FFT size, 1 to 8: 64 | 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

  trig:k = changed(kFFTsize, formants, Iter)
  if trig == 1 then
  reinit update
  endif
update:

  // portamento time function
  porttime:k = linseg:k(0, 0.001, 1)                 // ramp-up function
  kport:k init 0.05                                  // Portamento, 0 to 30
  porttime *= kport                                  // combine ramp-up and widget value

  iFFTsize:i = table:i(i(kFFTsize) - 1, gFFTsizes)

  feedback:k init 0                                  // Feedback 2, 0 to 0.99
  semis:k init 7                                     // Semitones, -24 to 24
  cents:k init 0                                     // Cents, -100 to 100
  Numerator:k init 3                                 // Numerator, 1 to 99
  Denominator:k init 2                               // Denominator, 1 to 99

  lev:k init 0.5                                     // Level, 0 to 1

  kscale:k = IntervalMode=1 ? semitone(semis) * cent(cents) : Numerator / Denominator

  if FB_mode == 3 then
  outL:a = pvscale_module_iter(inL, kscale, formants, i(Iter), FB_mode, porttime, iFFTsize)
  outR:a = pvscale_module_iter(inR, kscale, formants, i(Iter), FB_mode, porttime, iFFTsize)
  outL = ntrpol:a(inL, outL, mix)
  outR = ntrpol:a(inR, outR, mix)
  outL *= lev
  outR *= lev
  else
  kscale = portk(kscale, porttime)
  outL = pvscale_module(inL, kscale, formants, feedback, FB_mode, mix, lev, iFFTsize)
  outR = pvscale_module(inR, kscale, formants, feedback, FB_mode, mix, lev, iFFTsize)
  endif

  outs outR * 3.3, outR * 3.3
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
