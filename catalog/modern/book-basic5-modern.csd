<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-basic5-modern.csd: Slur with Short Notes
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.95, 0.1, 0.05, 0.01, 0.001)

// basic5.orc
// safe version of linseg for aamp.

instr 1
  dur:i = abs(p3)
  pch:k = p5
  pramp:i = 0.01
  i1:i = -1                     // phase for tied note
  iamp:i = p4                   // tied note starts at score amp
  endamp:i = p7                 // slur to amp of next note
  // envelope control
  startlen:i = 0.05
  endlen:i = 0.05

  ir:i = tival()
  tigoto start
  i1 = 0                        // first note, reset phase
  iamp = 0                      // set start amp
  // tighten attack if first note
  startlen = 0.01
  if p3 < 0 igoto start         // held note, must be a second one to slur to
  endamp = 0                    // and end amp to zero
start:
  adjust:i = startlen + endlen
  if dur >= adjust igoto doamp  // long note, we're safe ; adjust for short notes:
  startlen = dur / 2 - 0.0005   // don't want zero timespan
  endlen = startlen
  adjust = dur - 0.001          // ENSURE ilen != 0 for linseg
doamp:
  len:i = dur - adjust
  amp:a = linseg:a(iamp, startlen, p4, len, p4, endlen, endamp)

  // skip pitch ramp generation if not needed
  if ir == 0 || p6 == p5 kgoto slur1
  pchramp:k = linseg:k(p6, pramp, p5, dur - pramp, p5)
  pch = pchramp

slur1:
  // p9 sets peak of expression point
  slur:a = linseg:a(0, dur / 2, p9, dur / 2, 0) // expression envelope
  aamp:a = amp + slur
  sig:a = oscili:a(aamp, pch, 1, i1)
  outall sig
endin
</CsInstruments>
<CsScore>
// basic5.sco
// adds short notes to test linseg
// f1 0 1024 1

i 1 0    -1    .305  333 333 np4 0   .458
i 1 1    -0.7  .0305 523 pp5 np4 pp4 .183
i 1 1.7  -0.09 .244  500 pp5 np4 pp4 .153
i 1 1.79 -0.09 .275  475 pp5 np4 pp4 .168
i 1 1.88 -0.09 .305  452 pp5 np4 pp4 .183
i 1 1.97 -1    .61   417 pp5 np4 pp4 .305
i 1 2.97 1     .305  465 pp5 np4 pp4 .183
e
</CsScore>
</CsoundSynthesizer>
