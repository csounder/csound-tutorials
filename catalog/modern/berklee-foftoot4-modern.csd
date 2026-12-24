<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-foftoot4-modern.csd: FOF Toot 4: The Width of a Formant
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

// FOFTOOT4.orc

instr 105
  idur:i = p3
  amp:i = 0.305
  fund:i = 200
  form:i = 600
  oct:k = 0
  // kband         =         .1        ;LINSEG SWEEPS KBAND VALUE FROM 200 TO 1 TO 200, CAUSING A SHORT DECAY
  ris:k = 0.003  // changing to a long one, returning to short
  kdur:k = 0.02  // causing the bandwidth to be wide, change to narrow, and widen again.
  dec:k = 0.007
  olaps:i = 4
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 0

  band:k = linseg:k(200, p3 / 2, 1, p3 / 2, 200)
  sig1:a = fof(amp, fund, form, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall sig1
endin
</CsInstruments>
<CsScore>
i 105 0 10
</CsScore>
</CsoundSynthesizer>
