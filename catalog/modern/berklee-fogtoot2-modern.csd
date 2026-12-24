<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-fogtoot2-modern.csd: FOG Toot 2: The Speed of the Pointer
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "marimba.aif", 0, 4, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

// FOGTOOT2.orc

instr 2
  idur:i = p3
  amp:i = 0.763
  dens:i = 200
  ptch:i = 1
  spd:i = p4                   // examples of diffent pointer speed settings
  oct:k = 0
  band:k = 0
  ris:k = 1 / dens
  kdur:k = ris * 2
  dec:k = 1 / dens
  olaps:i = 3
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 1

  i1:i = sr / ftlen(fna)       // speed factor (relative to SR and table length)
  env2:a = phasor:a(i1 * spd)  // phase input for speed
  a1:a = fog(amp, dens, ptch, env2, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall a1
endin
</CsInstruments>
<CsScore>
// f3  0    1048576   1    "brahms.aif" 0 4 1

//instr st dur speed
i 2     0  3.5 1
i 2     +  5   2
i 2     +  5   .5
</CsScore>
</CsoundSynthesizer>
