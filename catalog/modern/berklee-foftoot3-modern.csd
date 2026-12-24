<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-foftoot3-modern.csd: FOF Toot 3: The Attack of a Grain
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

// FOFTOOT3.orc

instr 104       // linseg opcode decreases kris from .005 sec to .004 sec, etc...
  idur:i = p3   // every 2 seconds with .1 sec change time
  amp:i = 0.763
  fund:i = 200  // the shortening time for kris causes the skirtwidth to widen.
  form:i = 500
  oct:k = 0
  band:k = 0.1
  // kris
  kdur:k = 0.02
  dec:k = 0.007
  olaps:i = 4
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 0

  ris:k = linseg:k(0.005, 2, 0.005, 0.1, 0.004, 2, 0.004, 0.1, 0.003, 2, 0.003, 0.1, 0.002, 2, 0.002, 0.1, 0.001, 2, 0.001, 0.1, 0.0008, 2, 0.0008, 0.1, 0.0006)
  sig1:a = fof(amp, fund, form, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall sig1
endin
</CsInstruments>
<CsScore>
i 104 1 17
</CsScore>
</CsoundSynthesizer>
