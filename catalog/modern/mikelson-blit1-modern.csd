<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-blit1-modern.csd: Sync from Pulse Trains
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE
Tab10@global:i = ftgen(10, 0, 1024, -7, 200, 256, 5000, 256, 1000, 256, 1000, 256, 200)  // FCO DEEP DRONE
Tab11@global:i = ftgen(11, 0, 1024, -7, 4, 1024, 6)  // REZ DEEP DRONE
Tab12@global:i = ftgen(12, 0, 1024, 7, 1, 512, 1, 512, 1)  // ENVFCO
Tab13@global:i = ftgen(13, 0, 1024, 7, 1, 1024, 1)  // ENVREZ
Tab14@global:i = ftgen(14, 0, 1024, 7, 0, 64, 1, 256, .9, 640, .8, 64, 0)  // AMP

// a set of band limited instruments with resonant filter
// by hans mikelson 11/20/97
// partially derived from code by josep m comajuncosas-csound & tim stilson-ccrma

zakinit 30, 30
gfqcadj@global:i = 6600

// low frequency oscillator
instr 1

  amp:i = p4
  ilfo:i = p5
  wave:i = p6
  ioutch:i = p7

  klfo:k = oscil:k(amp, ilfo, wave)
  zkw klfo, ioutch

endin

// envelope
instr 2

  dur:i = p3
  amp:i = p4
  shape:i = p5
  ioutch:i = p6

  env:k = oscil:k(amp, 1 / dur, shape)
  zkw env, ioutch

endin

// oscillator synch (band limited impulse train)
instr 10

  dur:i = p3
  iamp:i = p4 * 10
  ifqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  lfoch:i = p11
  panl:i = sqrt(p12)
  panr:i = sqrt(1 - p12)
  krms:k init 0

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  klfo:k = zkr(lfoch)
  kfqc:k = ifqc + klfo
  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1)              // Avoid aliasing
  pulse2:a = buzz(1, ifqc * 1.02, sr / 2 / ifqc * 1.02, 1) // Avoid aliasing
  saw1dc:a = integ:a(pulse1)
  saw2dc:a = integ:a(pulse2)

  osyncdc:a = integ:a(pulse1 * abs(1 - saw2dc) + pulse2 * abs(1 - saw1dc))
  osync:a = osyncdc                                       // Remove DC offset
  axn:a = butterhp(osync, 20)

  // resonant lowpass filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outs kamp * yn2 * panl, kamp * yn2 * panr
endin

// oscillator synch (band limited impulse train)
instr 11

  dur:i = p3
  iamp:i = p4 * 10
  ifqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  lfoch:i = p11
  panl:i = sqrt(p12)
  panr:i = sqrt(1 - p12)
  krms:k init 0

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  klfo:k = zkr(lfoch)
  kfqc:k = ifqc + klfo
  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1)              // Avoid aliasing
  pulse2:a = buzz(1, ifqc * 1.02, sr / 2 / ifqc * 1.02, 1) // Avoid aliasing
  saw1dc:a = integ:a(pulse1)
  saw2dc:a = integ:a(pulse2)

  osyncdc:a = integ:a(pulse1 * abs(1 - saw2dc) + pulse2 * abs(1 - saw1dc))
  osync:a = osyncdc                                       // Remove DC offset
  axn:a = butterhp(saw1dc - 0.5, 20)

  // resonant lowpass filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outs kamp * yn2 * panl, kamp * yn2 * panr
endin
</CsInstruments>
<CsScore>
// TEMPLES OF TYRIA

// PART 1 DEEP DRONE

// LFO
//  Sta Dur Amp Fqc Wave LFOCh
i 1 0.0 1.0 0.5 .5  1    2  // Low Fqc

// ENVELOPE
//  Sta Dur Amp Shape OutKCh
i 2 0.0 1.0 1   12    3
i 2 0.0 1.0 1   13    4

// PWM
//   Sta Dur Amp   Pitch AmpEnv FcoEnv RezEnv FcoCh RezCh LFOCh Pan
i 11 0.0 1.0 .0977 8.00  14     10     11     3     4     2     .7
</CsScore>
</CsoundSynthesizer>
