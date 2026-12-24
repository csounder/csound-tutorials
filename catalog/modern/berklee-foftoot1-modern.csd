<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-foftoot1-modern.csd: FOF Toot 1: From Grain to Pitch
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

instr 101                                                 // foftoot1.orc
  idur:i = p3
  amp:i = 0.763
  // ifund
  form:i = 400
  oct:k = 0
  band:k = 0.75
  ris:k = 0.003
  // kdur
  dec:k = 0.007
  olaps:i = 4
  fna:i = 1
  fnb:i = 2
  totdur:i = p3
  iphs:i = 0
  fmode:i = 0

  fund:k = linseg:k(2, 13, 2, 10, 40, 10, 200)            // envelope to speed up the pitch rate
  kdur:k = linseg:k(0.5, 10, 0.01, 3, 0.01, 10, 0.01, 10, 0.01) // envelope to shorten the grain duration
  sig1:a = fof(amp, fund, form, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall sig1
endin
</CsInstruments>
<CsScore>
i 101 1 38
</CsScore>
</CsoundSynthesizer>
