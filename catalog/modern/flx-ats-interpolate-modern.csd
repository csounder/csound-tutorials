<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-interpolate-modern.csd: ATS: Reading between the Partials
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  iamp:i = p4                          // amplitude scaler
  freq:i = p5                          // frequency scaler
  atsfile:i = p7                       // atsfile
  itab:i = p6                          // audio table
  freqscal:i = 1                       // frequency scaler
  pars:i = ATSinfo(atsfile, 3)         // how many partials
  dur:i = ATSinfo(atsfile, 7)          // get duration
  time:k = line:k(0, p3, dur)          // time pointer

  ATSbufread time, freqscal, atsfile, pars // reads an ATS buffer
  kamp:k = ATSinterpread(freq)         // get the amp values according to freq
  aamp:a = interp(kamp)                // interpolate amp values
  aout:a = oscil3:a(aamp, freq, itab)  // synthesize

  outall aout * iamp
endin
</CsInstruments>
<CsScore>
// sine wave table

//  start dur amp freq atab atsfile
i 1 0     3   1   440  1    "test.ats"  // first partial
i 1 +     3   1   550  1    "test.ats"  // closer to first partial
i 1 +     3   1   660  1    "test.ats"  // half way between both
i 1 +     3   1   770  1    "test.ats"  // closer to second partial
i 1 +     3   1   880  1    "test.ats"  // second partial
e
</CsScore>
</CsoundSynthesizer>
