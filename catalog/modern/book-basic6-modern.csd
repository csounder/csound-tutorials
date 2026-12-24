<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-basic6-modern.csd: Flute with a Chiff
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.75, 0.1, 0.01, 0.01, 0.001)

// basic6.orc
// add chiff on tongued notes

instr 1
  dur:i = abs(p3)
  pch:k = p5
  pramp:i = 0.01
  i1:i = -1                                   // phase for tied note
  iamp:i = p4                                 // tied note starts at score amp
  endamp:i = p7                               // slur to amp of next note
  // envelope control
  startlen:i = 0.05
  endlen:i = 0.05
  achiff:a = a(0)                             // init chiff
  ir:i = tival()
  tigoto start
  i1 = 0                                      // first note, reset phase
  iamp = 0                                    // set start amp
  // tighten attack if first note
  startlen = 0.01
  if p3 < 0 igoto start                       // held note, must be a second one to slur to
  endamp = 0                                  // and end amp to zero
start:
  adjust:i = startlen + endlen
  if dur >= adjust igoto doamp                // long note, we're safe ; adjust for short notes:
  startlen = dur / 2 - 0.0005                 // don't want zero timespan
  endlen = startlen
  adjust = dur - 0.001                        // ENSURE ilen != 0 FOR LINSEG
doamp:
  len:i = dur - adjust
  amp:a = linseg:a(iamp, startlen, p4, len, p4, endlen, endamp)

  // add chiff on first note
  if ir == 1 goto slur                        // arate JUMP
  ichiff:i = p4 / 10                          // match chiff to volume of note
  fac1:i = 1
  fac2:i = 1./60.                             // (avoid division at audio rates)
  if p5 > 555 igoto chiff                     // HIGH FUNDAMENTAL c# ifac2 = ifac2 * 15 ;MORE PITCH ON LOWER NOTES
  igoto chiff1
chiff:
  fac1 = 5.0
chiff1:
  ramp:a = linseg:a(0, 0.005, ichiff, 0.01, ichiff * 0.5, 0.05, 0, 0, 0) // chiff shape
  anoise:a = rand:a(ramp)
  // 2 filters for fixed hf chiff
  achiff1:a = reson(anoise, 2000, 500, 1, 1)
  chiff2:a = reson(anoise * 0.5, 4000, 1000, 1, 1)
  // one filter for pitched chiff
  chiff3:a = reson(anoise, p5 * 2, 10, 0, 1)  // suppress auto rescale
  achiff = (achiff1 + chiff2) * fac1 + chiff3 * fac2

slur:
  // skip pitch ramp generation if not needed
  if ir == 0 || p6 == p5 kgoto slur1
  pchramp:k = linseg:k(p6, pramp, p5, dur - pramp, p5)
  pch = pchramp

slur1:
  // p9 sets peak of expression point
  aslur:a = linseg:a(0, dur * 0.5, p9, dur * 0.5, 0) // expression envelope
  aamp:a = amp + aslur
  flute:a = oscili:a(aamp, pch, 1, i1)
  sig1:a = butterlp(flute, 1000)              // ,1 ; trim partials of high notes
  // bug with balance: modulation artefacts!
  // asig balance asig1,aflute,1,1  ; NOT QUITE CLEAN ENOUGH YET
  outall sig1 * 1.6 + achiff * 0.25
  // out  asig + achiff*0.25
endin
</CsInstruments>
<CsScore>
// basic6.sco
// richer timbre, extra tongued notes

i 1 0    1     .305  333 333 0   0   .305
i 1 1    -0.7  .0305 523 523 np4 0   .183
i 1 1.7  -0.09 .244  500 pp5 np4 pp4 .153
i 1 1.79 -0.09 .275  475 pp5 np4 pp4 .168
i 1 1.88 0.09  .305  452 pp5 0   pp4 .183
i 1 1.97 -1    .366  417 417 np4 0   .305
i 1 2.97 1     .183  465 pp5 0   pp4 .183
e
</CsScore>
</CsoundSynthesizer>
