<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-basic4-modern.csd: Slur with Levels
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// basic4.orc
// here p7 is the amp of the NEXT note, for us to ramp towards
// and p8 is amp of previous note, to ramp from.
// NB how CSound processes these: the final npX, and first ppX vals will be zero
// p9 is the peak amp (expression)

instr 1
  dur:i = abs(p3)
  pch:k = p5
  pramp:i = 0.01
  i1:i = -1      // phase for tied note
  iamp:i = p4    // tied note starts at score amp
  endamp:i = p7  // and ramps to next note
  ir:i = tival()
  tigoto start
  i1 = 0         // first note, reset phase
  iamp = 0       // set start amp
  endamp = 0     // and end amp to zero
start:
  // base amplitude ramp from previous note to next note
  kamp:k = linseg:k(iamp, 0.02, p4, dur - 0.1, p4, 0.08, endamp)

  // skip pitch ramp generation if not needed
  if ir == 0 || p6 == p5 kgoto slur1
  pchramp:k = linseg:k(p6, pramp, p5, dur - pramp, p5)
  pch = pchramp

slur1:
  // p9 sets peak of expression point
  slur:k = linseg:k(0, dur / 2, p9, dur / 2, 0) // expression envelope
  kamp = kamp + slur
  // aamp =  amp + aslur   ; CLEAN THIS WAY, NO ZIPPER NOISE
tone:
  sig:a = oscili:a(kamp, pch, 1, i1)
  // asig oscili aamp,kpch,1,i1
  outall sig
endin
</CsInstruments>
<CsScore>
// there is still something not quite right about this sound:
// if you listen very carefully to the initial attack and the first slur point,
// you can hear a slight buzzing noise. You can remove this by lengthening the
// attack and decay time of the main envelope.
// however, we dont want slow attacks all the time! What is going on?
// In fact, the problem arises from the use of a slower control rate to update
// the envelope values. It's fine for most things, but for fast attacks it is
// still too coarse. By changing LINSEG to update on every sample (ie
// by makeing it an audio-rate generator) we can eliminate the problem.

// Expression control:
// in this instrument the expression is confined to a simple swell
// (or its inverse). It is clearly possible to define more segments in the
// linseg generator, either receiving parameters from the score, or selected
// en bloc by a number.
// However, a more flexible solution arises directly from the tie mechanism
// it is possible to define a single note as made up of several 'sub-notes'
// at the one pitch, each given its expression level. Notes of arbitrary
// expressive complexity can be created this way, the only precaution being
// the need, in the instrument definition, to ensure that line segment durations
// do not exceed the overall duration (for a given sub-note).

// basic4.sco
// add third slurred note, and try varied amps too

// neg p3 for a held note, NB: MUST use abs(p3) in orc!
i 1 0 -4 .61 333 pp5  // held note, but p3 still controls envelope
// the slurred note: amp is what the main note will have got to,
i 1 2 -2 .305 523 pp5  // special env for this
i 1 3 1  .229 415 pp5
e
</CsScore>
</CsoundSynthesizer>
