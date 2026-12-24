<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-fogtoot1-modern.csd: FOG Toot 1: One Grain a Second
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "marimba.aif", 0, 4, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab3@global:i = ftgen(3, 0, 524288, 1, "brahms.aif", 0, 4, 1)

// FOGTOOT1.orc

instr 1
  idur:i = p3
  amp:i = 0.763
  dens:i = 1              // fog density is grains/second, set to 1grain/sec
  ptch:i = 1
  spd:i = 1
  oct:k = 0
  band:k = 0
  ris:k = p4 / dens       // first event, grains are .8 sec long
  kdur:k = ris * 2        // (.4 rise & decay) and therefore don't
  dec:k = p4 / dens       // overlap. in the second event the grains
  olaps:i = 3             // are 2 sec. long and therefore overlap
  fna:i = 3               // to recreate the stored soundfile
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 1

  i1:i = sr / ftlen(fna)  // speed factor (relative to SR and table length)
  env2:a = phasor:a(i1 * spd) // phase input for speed
  a1:a = fog(amp, dens, ptch, env2, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall a1
endin
</CsInstruments>
<CsScore>
// instr    st   dur  (length of grain)/idens
i 1 0 10 .4
i 1 + 10 1
</CsScore>
</CsoundSynthesizer>
