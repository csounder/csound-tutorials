<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-fogtoot3-modern.csd: FOG Toot 3: Pitch without Speed
// Berklee College of Music student. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "marimba.aif", 0, 4, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

// FOGTOOT3.orc

instr 3
  idur:i = p3       // note event duration
  amp:i = 0.763     // note event amplitude
  dens:i = 200      // density of fog stream in grains/second
  ptch:i = p4       // examples of different pitch settings
  spd:i = 1         // pointer speed*origional (2=twice as fast)
  oct:k = 0         // octivation - removes grains to lover pitch
  band:k = 0        // bandwidth value 0 = wide, >0 = narrower
  ris:k = 1 / dens  // grain rise time
  kdur:k = ris * 2  // grain duration
  dec:k = 1 / dens  // grain decay
  olaps:i = 3       // memory allocation for overlaps. should=kdur*idens
  fna:i = 1         // source file function table #
  fnb:i = 2         // rise/decay envlope f #
  totdur:i = idur   // total duration of note event
  iphs:i = 0        // inital phase of fundamental (optional)
  fmode:i = 1       // for ipitch, see manual.

  i1:i = sr / ftlen(fna) // speed factor (relative to SR and table length)
  env2:a = phasor:a(i1 * spd) // phase input for speed
  a1:a = fog(amp, dens, ptch, env2, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall a1
endin
</CsInstruments>
<CsScore>
// f3  0    1048576   1    "brahms.aif"   0 4 1

//instr st dur pitch
i 3     0  3.5 1
i 3     +  5   2
i 3     +  5   .5
</CsScore>
</CsoundSynthesizer>
