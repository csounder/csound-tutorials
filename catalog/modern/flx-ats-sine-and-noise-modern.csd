<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-sine-and-noise-modern.csd: ATS: Balance of Tone and Noise
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Some macros

instr 1
  atsfile:i = p11

  i_number_of_partials:i = ATSinfo(atsfile, 3)
  i_duration:i = ATSinfo(atsfile, 7)

  amp:i = p4                      // amplitude scaler
  freqdev:i = 2^(p5 / 12)         // frequency deviation (p5=semitones up or down)
  sinlev:i = p6                   // deterministic part gain
  noislev:i = p7                  // residual part gain

  npars:i = (p8 < 1 ? i_number_of_partials : p8) // inpars can not be <=0
  pofst:i = (p9 < 0 ? 0 : p9)     // partial offset can not be < 0
  pincr:i = (p10 < 1 ? 1 : p10)   // partial increment can not be <= 0
  imax:i = pofst + npars * pincr  // max. partials allowed

  if imax <= i_number_of_partials igoto OK
  // if we are here, something is wrong!
  // set npars to zero, so as the output will be zero and the user knows
  npars = 0
  pofst = 0
  pincr = 1
OK:                               // data is OK

  time:k = linseg:k(0, p3, i_duration)
  sig:a = ATSsinnoi(time, sinlev, noislev, freqdev, atsfile, npars, pofst, pincr)

  outall (sig * amp) * 0.3
endin
</CsInstruments>
<CsScore>
// change to put any ATS file you like

//  start dur  amp freqdev sinlev noislev npars offset pincr atsfile
i 1 0     3.66 .79 0       1      0       0     0      1     "female-speech.ats"
// deterministic only
i 1 + 3.66 .79 0 0 1 0 0 1 "female-speech.ats"
// residual only
i 1 + 3.66 .79 0 1 1 0 0 1 "female-speech.ats"
// deterministic and residual
//  start dur  amp freqdev sinlev noislev npars offset pincr atsfile
i 1 +     3.66 2.5 0       1      0       80    60     1     "female-speech.ats"
// from partial 60 to partial 140, deterministic only
i 1 + 3.66 2.5 0 0 1 80 60 1 "female-speech.ats"
// from partial 60 to partial 140, residual only
i 1 + 3.66 2.5 0 1 1 80 60 1 "female-speech.ats"
// from partial 60 to partial 140, deterministic and residual
e
</CsScore>
</CsoundSynthesizer>
