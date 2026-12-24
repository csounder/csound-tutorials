<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-foftoot2-modern.csd: FOF Toot 2: Shaking the Pitch
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

// FOFTOOT2.orc

instr 103
  idur:i = p3
  amp:i = 0.305
  fund:i = 200                      // 200 HZ pitch rate
  form:k = 400
  oct:k = 0
  band:k = 0.75
  ris:k = 0.003
  kdur:k = 0.02                     // 20 ms grains
  dec:k = 0.007
  olaps:i = 4
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 1

  env1:k = oscil:k(150, 0.25, 1)    // LFO for pitch rate
  env2:k = linseg:k(0, 1, 0, 3, 1)  // envlelope for LFO
  env3:k = env1 * env2
  sig1:a = fof(amp, fund, form + env3, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall sig1
endin

instr 102
  idur:i = p3
  amp:i = 0.305
  fund:i = 2                        // 2 HZ pitch rate
  form:k = 400
  oct:k = 0
  band:k = 0.75
  ris:k = 0.003
  kdur:k = 0.25                     // long grains (.25 sec)
  dec:k = 0.007
  olaps:i = 4
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  fmode:i = 1

  env1:k = oscil:k(150, 0.25, 1)    // oscilates pitch rate up and down by 150 Hz, at 1/4 cycle per second
  env2:k = linseg:k(0, 1, 0, 3, 1)  // envelopes lfo on pitch rate
  env3:k = env1 * env2
  sig1:a = fof(amp, fund, form + env3, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  outall sig1
endin
</CsInstruments>
<CsScore>
i 102 1  15
i 103 17 20
</CsScore>
</CsoundSynthesizer>
