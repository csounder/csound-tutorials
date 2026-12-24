<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-cross-modern.csd: ATS: One Sound Gives Its Levels to Another
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ATS files

instr 1
  amp:i = p4           // general amplitude scaler

  lev1:i = p5          // level of iats1 partials
  fd1:i = 2^(p6 / 12)  // frequency deviation for iats1 partials

  lev2:i = p7          // level of ats2 partials
  fd2:i = 2^(p8 / 12)  // frequency deviation for iats2 partials

  tau:i = p9           // audio table

  np1:i = ATSinfo("flute-A5.ats", 3)
  np2:i = ATSinfo("oboe-A5.ats", 3)
  dur1:i = ATSinfo("flute-A5.ats", 7)
  dur2:i = ATSinfo("oboe-A5.ats", 7)

  time:k = line:k(0, p3, dur1)
  time2:k = line:k(0, p3, dur2)

  ATSbufread time, fd1, "flute-A5.ats", np1
  aout:a = ATScross(time2, fd2, "oboe-A5.ats", tau, lev2, lev1, np2)

  outall (aout * amp) * 0.89

endin
</CsInstruments>
<CsScore>
// sine wave for the audio table

//  start dur amp lev1 f1 lev2 f2 table
i 1 0     2.3 .75 0    0  1    0  1  // original oboe
i 1 +     .   .   0.25 .  .75  .  .  // oboe 75%, flute 25%
i 1 +     .   .   0.5  .  0.5  .  .  // oboe 50%, flute 50%
i 1 +     .   .   .75  .  .25  .  .  // oboe 25%, flute 75%
i 1 +     .   .   1    .  0    .  .  // oboe partials with flute's amplitudes

e
</CsScore>
</CsoundSynthesizer>
