<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// neuwirth-tuning1-modern.csd: Musical Temperaments Tone
// Erich Neuwirth. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // use GEN10 to compute a sine wave
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 23, 0.948, 15, 1.000, 17, 0.973, 10, 0.869, 503, 1.000, 388, 0.921, 28, 0.697, 10, 0.408, 17, 0.092, 13, 0)  // master envelope
Tab5@global:i = ftgen(5, 0, 1024, 7, 0, 23, 0.948, 15, 1.000, 17, 0.973, 10, 0.869, 0, 0.0, 959, 0)  // attack
Tab6@global:i = ftgen(6, 0, 1024, 7, 0.0, 570, 1.0, 454, 0.0)  // decay hump
Tab7@global:i = ftgen(7, 0, 1024, 7, 1.0, 28, 0.757, 10, 0.443, 17, 0.010, 13, 0, 956, 0)  // release shape
Tab8@global:i = ftgen(8, 0, 1024, 7, 0.0, 177, 0.948, 115, 1.000, 131, 0.973, 77, 0.869, 216, 0.658, 77, 0.385, 131, 0.087, 100, 0)  // envelope for short notes

// tuning.orc
// instrument used in
// Erich Neuwirth
// Musical Temperaments
// Springer Verlag
// isbn 3-211-83040-5
// the instrument has the wave shape sin(x)/(const-cos(x))
// the constant is frequency dependent

glowavf@global:i = 100
ghiwavf@global:i = 1000
gloenvf@global:i = 100
ghienvf@global:i = 1000
glowavv@global:i = 1.03
ghiwavv@global:i = 1.5
gloenvv@global:i = 1.75
ghienvv@global:i = 1
gattime@global:i = 65 / 1024
greltime@global:i = 68 / 1024
gattend@global:i = 0.868
grelstart@global:i = 0.921
gdecup@global:i = grelstart - gattend
gdechump@global:i = 0.102

instr 1                      // sin(t)/(a-cos(t))

  wavlin:i = p5
  wavlin = (wavlin < glowavf ? glowavf : wavlin)
  wavlin = (wavlin > ghiwavf ? ghiwavf : wavlin)
  wavlin = (wavlin - glowavf) / (ghiwavf - glowavf)
  wavlin = glowavv + wavlin * (ghiwavv - glowavv)

  envlin:i = p5
  envlin = (envlin < gloenvf ? gloenvf : envlin)
  envlin = (envlin > ghienvf ? ghienvf : envlin)
  envlin = (envlin - gloenvf) / (ghienvf - gloenvf)
  envlin = gloenvv + envlin * (ghienvv - gloenvv)

  iwav:i = wavlin
  ienv:i = envlin

  wavconst:i = exp(log(iwav * iwav - 1) / 2)

  ax:a = phasor:a(p5)        // phase for wave frequency
  ay:a = phasor:a(p5, 0.25)  // shifted phase for wave frequency to get cosine
  a1:a = table:a(ax, 1, 1)   // sine
  a2:a = table:a(ay, 1, 1)   // cosine
  awav:a = p4 * wavconst * a1 / (iwav - a2) // waveform standardized for volume p4

  dur:k = p3
  kx:k = phasor:k(1 / dur)   // one cycle per note
  envshort:k = table:k(kx, 8, 1)

  kt:k = dur * kx            // time for whole note

  tatt:k = kt / ienv         // slower phase for attack
  dectime:k = dur - gattime * ienv - greltime
  tdec:k = (kt - ienv * gattime) / dectime
  tdec = (tdec < 0 ? 0 : tdec)
  tdec = (tdec > 1 ? 1 : tdec)
  trel:k = kt - dur + greltime

  att:k = table:k(tatt, 5, 1)

  decfact:k = dectime / (1 - gattime * ienv - greltime)
  decfact = (decfact > 1 ? 1 : decfact)
  dec1:k = table:k(tdec, 6, 1)
  dec2:k = (decfact * tdec * gdecup) + gattend
  dec:k = dec2 + dec1 * decfact * gdechump

  rel:k = table:k(trel, 7, 1)
  rel = rel * (gattend + gdecup * decfact)

  envlong:k = att
  envlong = (kt > ienv * gattime ? dec : envlong)
  envlong = (kt > dur - greltime ? rel : envlong)

  kenv:k = (dectime > 0 ? envlong : envshort)

  outall kenv * awav

endin
</CsInstruments>
<CsScore>
// Erich Neuwirth <neuwirth@smc.univie.ac.at>
// Computer Supported Didactics Working Group, Univ. Vienna
// Visit our SunSITE at http://sunsite.univie.ac.at
// tuning.sco

s
i 1 0   0.5 .244 264
i 1 0.5 0.5 .244 330
i 1 1   0.5 .244 396

i 1 1.5 1 .244 264
i 1 1.5 1 .244 330
i 1 1.5 1 .244 396

i 1 2.5 0.5 .244 792
i 1 3   1   .244 792
i 1 4   0.5 .244 660
i 1 4.5 1   .244 660
</CsScore>
</CsoundSynthesizer>
