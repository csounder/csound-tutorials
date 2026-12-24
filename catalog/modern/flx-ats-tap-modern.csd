<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-tap-modern.csd: ATS: Four Partials from One Buffer
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  amp:i = p4 / 4                          // amplitude scaler
  freq:i = p5                             // frequency scaler
  itab:i = p6                             // audio table
  ip1:i = p7                              // first partial to be synthesized
  ip2:i = p8                              // second partial to be synthesized
  ip3:i = p9                              // third partial to be synthesized
  ip4:i = p10                             // fourth partial to be synthesized
  atsfile:i = p11                         // atsfile

  pars:i = ATSinfo(atsfile, 3)            // get how many partials
  dur:i = ATSinfo(atsfile, 7)             // get duration

  time:k = line:k(0, p3, dur)             // time pointer

  ATSbufread time, freq, atsfile, pars    // reads an ATS buffer

  kf1:k, ka1:k ATSpartialtap ip1          // get the amp values according each partial number
  af1:a = interp(kf1)
  aa1:a = interp(ka1)
  kf2:k, ka2:k ATSpartialtap ip2          // ditto
  af2:a = interp(kf2)
  aa2:a = interp(ka2)
  kf3:k, ka3:k ATSpartialtap ip3          // ditto
  af3:a = interp(kf3)
  aa3:a = interp(ka3)
  kf4:k, ka4:k ATSpartialtap ip4          // ditto
  af4:a = interp(kf4)
  aa4:a = interp(ka4)

  a1:a = oscil3:a(aa1, af1 * freq, itab)  // synthesize each partial
  a2:a = oscil3:a(aa2, af2 * freq, itab)  // ditto
  a3:a = oscil3:a(aa3, af3 * freq, itab)  // ditto
  a4:a = oscil3:a(aa4, af4 * freq, itab)  // ditto

  outall ((a1 + a2 + a3 + a4) * amp) * 4.2
endin
</CsInstruments>
<CsScore>
// sine wave table

i 1 0 3 10  1 1 1  5  11 13 "oboe-A5.ats"
i 1 + 3 7   1 1 1  6  14 17 "oboe-A5.ats"
i 1 + 3 400 1 1 15 16 17 18 "oboe-A5.ats"

e
</CsScore>
</CsoundSynthesizer>
