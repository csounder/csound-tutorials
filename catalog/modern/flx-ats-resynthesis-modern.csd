<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-resynthesis-modern.csd: ATS: Resynthesis from Partials
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 512, 0, 512, 1)
Tab3@global:i = ftgen(3, 0, 1024, -5, 8, 128, 8, 896, .001)

// Some macros

instr 1

  atsfile:i = p11
  i_number_of_partials:i = ATSinfo(atsfile, 3)
  i_duration:i = ATSinfo(atsfile, 7)

  amp:i = p4                      // amplitude scaler
  freqdev:i = 2^(p5 / 12)         // frequency deviation (p5=semitones up or down)
  itable:i = p6                   // audio table

  npars:i = (p7 < 1 ? i_number_of_partials : p7) // inpars can not be <=0
  pofst:i = (p8 < 0 ? 0 : p8)     // partial offset can not be < 0
  pincr:i = (p9 < 1 ? 1 : p9)     // partial increment can not be <= 0
  imax:i = pofst + npars * pincr  // max. partials allowed

  if imax <= i_number_of_partials igoto OK
  // if we are here, something is wrong!
  // set npars to zero, so as the output will be zero and the user knows
  npars = 0
  pofst = 0
  pincr = 1
OK:                               // data is OK

  gatefn:i = p10                  // amplitude scaling table

  time:k = linseg:k(0, p3, i_duration)
  sig:a = ATSadd(time, freqdev, atsfile, itable, npars, pofst, pincr, gatefn)

  outall sig * amp
endin
</CsInstruments>
<CsScore>
// change to put any ATS file you like

// audio table (sine)
// some tables to test amplitude gating
// f2 reduce progressively partials with amplitudes from 0.5 to 1
// and eliminate partials with amplitudes below 0.5 (-6dBFs)
// f3 boost partials with amplitudes from 0 to 0.125 (-12dBFs)
// and attenuate partials with amplitudes from 0.125 to 1 (-12dBFs to 0dBFs)

//  start dur  amp freq atable npars offset pincr gatefn atsfile
i 1 0     2.82 1   0    1      0     0      1     0      "basoon-C4.ats"
i 1 +     .    1   0    1      0     0      1     2      "basoon-C4.ats"
i 1 +     .    .8  0    1      0     0      1     3      "basoon-C4.ats"

e
</CsScore>
</CsoundSynthesizer>
