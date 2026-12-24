<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-scanned-state-d-modern.csd: D State: Fof Clouds
// Matthew J. Thies. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // SIGMOID
Tab3@global:i = ftgen(3, 0, 4096, 8, 0.000000, 1274, 0.190000, 1456, -0.100000, 1366, 0.000000)  // SINUSOID
Tab4@global:i = ftgen(4, 0, 4096, 8, 0.000000, 507, 0.300000, 1092, -0.080000, 2497, 0.000000)  // MOVE LEFT
Tab5@global:i = ftgen(5, 0, 4096, 8, 0.000000, 2769, -0.130000, 806, 0.270000, 521, 0.000000)  // MOVE RIGHT

// d state
// matthew j thies 5/4/00
// example of readable orc/sco format

gcmb@global:a init 0
grvb@global:a init 0

instr 1                                                   // FOF w/envelopes, drone instr
  amp:k = ampdbfs(p4)
  fund1:i = p5
  fund2:i = p6
  form1:i = p7
  form2:i = p8
  oct1:i = p9
  oct2:i = p10
  band1:i = p11
  band2:i = p12
  ris:i = p13
  dur1:i = p14
  dur2:i = p15
  dec:i = p16
  olaps:i = p17                                           // roughly --> kfund * kdur
  fna:i = 1
  fnb:i = 2
  iphs:i = p18
  fmode:i = p19
  kpan:k = p20
  rvbsnd:i = p21                                          // reverb send range 0-1
  cmbsnd:i = p22
  viblvl:k = p23
  totdur:i = p24
  vibfrq:k = linseg:k(4.5, p3 * 0.2, 5, p3 * 0.6, 5, p3 * 0.2, 4) // vibrato frequency envelope
  vibdel:k = linseg:k(0, p3 * 0.2, 0.1, p3 * 0.3, 1, p3 * 0.4, 0.25) // vibrato delay
  vib:a = oscil:a(viblvl, vibfrq, 1)                      // vibrato
  ampenv:k = expseg:k(0.01, p3 * 0.08, 0.75, p3 * 0.62, 1, p3 * 0.3, 0.01) // amplitude envelope
  fundenv:k = linseg:k(fund1, p3, fund2)                  // fundamental envelope
  formenv:k = linseg:k(form1, p3, form2)                  // formant envelope
  octenv:k = linseg:k(oct1, p3 * 0.5, oct1, p3 * 0.3, oct2) // octaviation envelope
  bandenv:k = linseg:k(band1, p3, band2)                  // bandwidth envelope
  durenv:k = expseg:k(dur1, p3 * 0.7, dur2)               // grain duration envelope
  sig:a = fof(amp, fundenv + (vib * vibdel), formenv, octenv, bandenv, ris, durenv, dec, olaps, fna, fnb, totdur, iphs, fmode)
  a1:a = sig * ampenv
  outs a1 * kpan, a1 * (1 - kpan)
  grvb = grvb + (a1 * rvbsnd)
  gcmb = gcmb + (sig * cmbsnd)
endin

instr 3                                                   // FOF, pulse instr
  amp:k = ampdbfs(p4)
  fund:i = cpspch(p5)
  form:i = p6
  oct1:i = p7
  oct2:i = p8
  band:i = p9
  ris:i = p10
  dur:i = p11
  dec:i = p12
  olaps:i = p13                                           // roughly --> kfund*kdur
  fna:i = 1
  fnb:i = 2
  iphs:i = p14
  fmode:i = p15
  kpan:k = p16
  rvbsnd:i = p17                                          // reverb send range 0-1
  vibdpth:k = p18
  totdur:i = p3
  panfn:i = p19
  vibdel:k = linseg:k(0, p3 * 0.3, 0.1, p3 * 0.4, 1, p3 * 0.3, 0.5) // vibrato delay
  vib:a = oscil:a(vibdpth, 5, 1)                          // vibrato
  ampenv:k = linseg:k(0, p3 * 0.3, 1, p3 * 0.5, 0.75, p3 * 0.2, 0) // amplitude envelope
  octenv:k = linseg:k(oct1, p3 * 0.5, oct2)               // octaviation envelope
  panenv:k = oscil:k(1, 1 / p3, panfn)                    // panning oscil
  sig:a = fof(amp, fund + (vib * vibdel), form, octenv, band, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  a1:a = sig * ampenv
  outs a1 * panenv, a1 * (1 - panenv)
  grvb = grvb + (a1 * rvbsnd)
endin

instr 198                                                 // global comb
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outs acomb * env, acomb * env
  gcmb = 0
endin

instr 199                                                 // global reverb
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb, rvb
  grvb = 0
endin
</CsInstruments>
<CsScore>
// PAN FUNCTIONS

// Tempo statements
//    t1  tempo1  t2  tempo2  t3  tempo3  t4  tempo4  t5  tempo5  t6  tempo6  t7  tempo7
t 0 50 48 60 62 69 75 65 78 73 79 72 80 60

// FOF DRONE
// P1  p2  p3   p4   p5   p6     p7     p8      p9    p10   p11    p12    p13   p14    p15    p16   p17    p18   p19    p20  p21     p22    p23     p24
//in st dur     amp fund1 fund2 form1 form2 oct1 oct2 band1 band2 ris  dur1 dur2 dec  olaps phs fmode pan rvbsnd cmbsnd viblvl totdur
i 1  0  36      -15 200   200   250   650   0    1    0     20    .001 .02  .2   .007 200   0   1
    .5  .1     0      .8     100
i 1  28 5.33333 .   300   300   350   475   .    0    .     .     .    .    .05  .    40    .   .
    .   .      .      .5     60

// FOF PULSE
// P1  p2  p3   p4   p5  p6    p7    p8    p9    p10   p11   p12   p13    p14   p15    p16   p17    p18      p19
//in st dur     amp fund form oct1 oct2 band ris dur  dec olaps phs fmode pan rvbsnd vibdpth panfn
i 3  10 16      -26 2    1080 1    0    90   .01 .018 .07 40    0   1     .5  .5     .3      4
i 3  18 .       -27 3    2650 0    .    120  .   .    .   .     .   .     .   .      .       5
i 3  30 3.33333 -30 .    2900 1    .    130  .   .    .   .     .   .     .   .      .       3

// GLOBAL COMB
// p1   p2  p3   p4    p5
//in  st dur time loop
i 198 0  36  10   .5

// GLOBAL REVERB
// p1   p2  p3   p4      p5
//in  st dur rvbtim hiatn
i 199 0  36  1      .5

e
</CsScore>
</CsoundSynthesizer>
