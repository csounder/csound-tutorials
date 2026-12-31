<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-pitch-modern.csd: The Trick with i()
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, 0, .3, 0, .1, 0, .5)

// Random Pitch Instrument
// This instrument chooses random pitches
// using the Csound i() function to access
// the most recent output from a rand unit
// and make it available at i-time.  Note
// that on the very first note of the score
// that value will always be zero, so it is
// necessary to generate a value using the
// seed, itself. Also note that after the
// first note, the rand seed must be set to
// 1 to ensure that the random sequence
// continues for succeeding notes. RP

instr 1
  amp:i = p4
  iseed:i = p5
  rndamp:i = 36
  if (iseed < 0) igoto resume
  krndval:k init iseed * rndamp
resume:
  krndval = rand:k(rndamp, iseed)
  irndval:i = i(krndval)
  midinn:i = int(irndval) + rndamp + 24  // midi notes from 24 - 96
  cps:i = cpsoct(3.00 + midinn / 12)
  sig:a = oscili:a(amp, cps, 1)          // sine
  sig = linen:a(sig, 0.1 * p3, p3, 0.2 * p3)
  outall (sig / 163840)*0.525
endin
</CsInstruments>
<CsScore>
// test score for the random pitch instrument

t00 120

// st dur amp seed

i 1 0 .33 20000 2

i 1 + . . -1

i

i

i

i

i

i

i

i

i

i

i

i

e
</CsScore>
</CsoundSynthesizer>
