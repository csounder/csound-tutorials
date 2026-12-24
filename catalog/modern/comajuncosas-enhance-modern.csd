<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-enhance-modern.csd: Exciter
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32769, 10, 1)  // A SINUNSOID
Tab2@global:i = ftgen(2, 0, 32769, 13, 1, 1, 0, 0, 0, 1, 0, 1)  // SPLIT INTO 2ND AND 3RD HARM
Tab3@global:i = ftgen(3, 0, 8193, 10, 8, 0, 4, 0, 2, 0, 1)  // A SIMPLE WAVEFORM...

// josep m comajuncosas
// csound activist
// gelida@lix.intercom.es

// orc:

grev@global:a init 0

instr 1                                // spectralizer, a psychoacustic exciter.
  // 2nd and 3rd harm equally weighted (stolen from a wavelab plug-in ;-) )

  maxamp:i = 0.211                     // 1 max. imaxamp gives full effect
  hpfreq:i = p6
  dens:i = p5
  mix:i = 0.3                          // retain 30% of the original signal
  freq:i = cpspch(p4)
  env:a = linen:a(1, 0.4, p3, 0.4 * p3)
  sig:a = oscili:a(env, freq, 3)       // put here your signal normalized

  lpfilt:a = tone(sig, sr / 6)         // kind of anti-alias ...; <- improve this
  treble:a = butterhp(lpfilt, hpfreq)  // don´t affect freqs below ihpfreq;
  // <-would be better a atone?
  norm:a = balance(treble, sig)        // restitute original power; <-is this the
  // best way to do it?

  wsh:a = norm * ftlen(2) / 2 * dens   // idens further scales the effect
  ahm:a = tablei:a(wsh, 2, 0, ftlen(2) / 2) // waveshape (split into 2 & 3rd
  // harm.)

  aout:a = balance((mix * sig + (1 - mix) * ahm), sig * maxamp) // <- what happens
  // with final amplitude...?
  outall 0.2 * aout
  grev = 0
  grev = grev + aout
endin

instr 2                                // phase-modulator, from clm docs
  // very similar to instr 1. i´m not sure where the phase modulation is...

  maxamp:i = 0.211                     // 1 max. imaxamp gives full effect
  freq:i = cpspch(p4)
  maxmod:i = p5                        // keep this value small

  env:a = linen:a(1, 0.4, p3, 0.4 * p3)
  fmindx:a = maxmod * env
  sig:a = oscili:a(env, freq, 3)       // put here your signal normalized

  sin1:a = tablei:a(sig * ftlen(1) / 2, 1, 0, ftlen(1) / 2)
  mod:a = fmindx * sin1
  sin2:a = tablei:a((0.25 * sig + mod) * ftlen(1) / 2, 1, 0, ftlen(1) / 2)
  // as long as FN1 = sin the signal will be aliased...

  aout:a = balance(sin2, sig * maxamp)
  outall 0.2 * aout
  grev = 0
  grev = grev + aout
endin

instr 3                                // some reverb
  sig:a = reverb2(grev, 5, 0.8)
  outall 0.5 * sig

endin
</CsInstruments>
<CsScore>
// SCO:

i 3 0.08 35
//  HERE BLADE RUNNER'S LEIT MOTIV...
i 1 0    4     9.00     .3   3000
i 1 3    2     9.02     .4   3000
i 1 4    5     8.09     .5   1000
i 1 8    6     8.07     .2   2000

i 2 15    4.5 9.00 .5
i 2 18.5  1.5 9.02 .6
i 2 19    4.5 9.05 .7
i 2 22.5  .8  9.04 .4
i 2 22.75 .8  9.02 .4
i 2 23    6   9.04 .4

e
</CsScore>
</CsoundSynthesizer>
