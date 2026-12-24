<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-noise-resynthesis-modern.csd: ATS: Resynthesis from Noise
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Some macros

instr 1

  atsfile:i = p8
  i_duration:i = ATSinfo(atsfile, 7)

  amp:i = p4                    // amplitude scaler

  inb:i = (p5 < 1 ? 25 : p5)    // inb can not be <=0
  bofst:i = (p6 < 0 ? 0 : p6)   // band offset cannot be < 0
  bincr:i = (p7 < 1 ? 1 : p7)   // band increment cannot be <= 0
  imax:i = bofst + inb * bincr  // max. bands allowed

  if imax <= 25 igoto OK
  // if we are here, something is wrong!
  // set nb to zero, so as the output will be zero and the user knows
  inb = 0
  bofst = 0
  bincr = 1
OK:                             // data is OK

  time:k = linseg:k(0, p3, i_duration)
  sig:a = ATSaddnz(time, atsfile, inb, bofst, bincr)

  outall sig * amp
endin
</CsInstruments>
<CsScore>
// change to put any ATS file you like

//    start dur  amp nbands bands_offset bands_incr atsfile
i 1 0 7.32 1 25 0  1 "female-speech.ats"  // all bands
i 1 + .    . 15 10 1 "female-speech.ats"  // from 10 to 25 step 1
i 1 + .    . 8  1  3 "female-speech.ats"  // from 1 to 24 step 3
i 1 + .    . 5  15 1 "female-speech.ats"  // from 15 to 20 step 1

e
</CsScore>
</CsoundSynthesizer>
