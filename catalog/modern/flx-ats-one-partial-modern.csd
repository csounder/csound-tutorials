<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-one-partial-modern.csd: ATS: One Partial of a Sound
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  iamp:i = p4                                 // amplitude scaler
  ifreq:i = p5                                // frequency scaler
  par:i = p6                                  // partial required
  itab:i = p7                                 // audio table
  atsfile:i = p8                              // ats file

  dur:i = ATSinfo(atsfile, 7)                 // get duration

  time:k = line:k(0, p3, dur)                 // time pointer

  kfreq:k, kamp:k ATSread time, atsfile, par  // get frequency and amplitude values
  aamp:a = interp(kamp)                       // interpolate amplitude values
  afreq:a = interp(kfreq)                     // interpolate frequency values
  aout:a = oscil3:a(aamp * iamp, afreq * ifreq, itab) // synthesize with amp and freq scaling

  outall aout
endin
</CsInstruments>
<CsScore>
// sine wave table

//  start dur amp freq par tab atsfile
i 1 0     3   1   1    1   1   "flute-A5.ats"
i 1 0     .   .1  .    2   .   "flute-A5.ats"
i 1 0     .   1   .    3   .   "flute-A5.ats"
i 1 0     .   .1  .    4   .   "flute-A5.ats"
i 1 0     .   1   .    5   .   "flute-A5.ats"
i 1 0     .   .1  .    6   .   "flute-A5.ats"
i 1 0     .   1   .    7   .   "flute-A5.ats"
i 1 0     .   .1  .    8   .   "flute-A5.ats"
i 1 0     .   1   .    9   .   "flute-A5.ats"
i 1 0     .   .1  .    10  .   "flute-A5.ats"
e
</CsScore>
</CsoundSynthesizer>
