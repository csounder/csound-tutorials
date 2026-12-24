<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-basic8-modern.csd: Legato Flute
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.75, 0.1, 0.01, 0.01, 0.001)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)

// basic7.orc
// reasonably complete legato flute!

instr 1
  dur:i = abs(p3)
  pch:k = p5
  pramp:i = 0.01
  i1:i = -1                               // phase for tied note
  iamp:i = p4                             // tied note starts at score amp
  endamp:i = p7                           // slur to amp of next note
  // envelope control
  startlen:i = 0.05
  endlen:i = 0.05
  // expression variables
  att:i = dur * p10
  dec:i = dur - att
  // vibrato
  dovib:i = 1

  ir:i = tival()
  tigoto start
  i1 = 0                                  // first note, reset phase
  iamp = 0                                // set start amp
  // tighten attack if first note
  startlen = 0.01
  if p3 < 0 igoto start                   // HELD NOTE, MUST BE A SECOND ONE TO SLUR TO iendamp = 0 ; AND END AMP TO ZERO
start:
  adjust:i = startlen + endlen
  if dur >= adjust igoto doamp            // long note, we're safe ; adjust for short notes:
  startlen = dur / 2 - 0.0005             // DON'T WANT ZERO TIMESPAN iendlen = istartlen
  adjust = dur - 0.001                    // ENSURE ilen != 0 FOR LINSEG
  dovib = 0                               // no vibrato on short notes
doamp:
  len:i = dur - adjust
  amp:a = linseg:a(iamp, startlen, p4, len, p4, endlen, endamp)

  // add chiff on first note
  if ir == 1 goto slur                    // arate JUMP
  ichiff:i = p4 / 10                      // match chiff to volume of note
  // balance chiffs with register
  fac1:i = 1
  fac2:i = 1./60.                         // (avoid division at audio rates)

  if p5 > 555 igoto chiff                 // HIGH FUNDAMENTAL c# ifac2 = ifac2 * 15 ; MORE PITCH ON LOWER NOTES
  igoto chiff1
chiff:
  fac1 = 5.0                              // boost fixed chiff for high notes
chiff1:
  ramp:a = linseg:a(0, 0.005, ichiff, 0.01, ichiff * 0.5, 0.05, 0, 0, 0) // chiff shape
  anoise:a = rand:a(ramp)
  // 2 filters for fixed hf chiff
  achiff1:a = reson(anoise, 2000, 500, 1, 1)
  chiff2:a = reson(anoise * 0.5, 4000, 1000, 1, 1)
  // one filter for pitched chiff
  chiff3:a = reson(anoise, p5 * 2, 10, 0, 1) // suppress auto rescale
  achiff:a = (achiff1 + chiff2) * fac1 + chiff3 * fac2

slur:
  // skip pitch ramp generation if not needed
  if ir == 0 || p6 == p5 kgoto slur1
  pchramp:k = linseg:k(p6, pramp, p5, dur - pramp, p5)
  pch = pchramp

slur1:
  // p9 sets peak of expression point, p10 moves it
  aslur:a = linseg:a(0, att, p9, dec, 0)  // expression envelope
  // skip vibrato if short note
  if dovib == 0 goto play
  vib:a = oscili:a(0.5, 4.5, 2, 0.25)     // medium speed, assumes sine from F2
  vib = vib + 0.5
  aslur = aslur * vib
play:
  aamp:a = amp + aslur
  flute:a = oscili:a(aamp, pch, 1, i1)
  // asig1 butterlp aflute,1000,1   ; TRIM PARTIALS OF HIGH NOTES
  // bug with balance: modulation artefacts!
  // asig BALANCE asig1,aflute,1,1
  // not quite clean enough yet
  // out  asig1*1.6 + achiff*0.25 ; HARD RESCALING INSTEAD
  outall flute + achiff * 0.25
endin
</CsInstruments>
<CsScore>
// syrinx.sco : the first line
// flute
// vibrato: instr assumes sine
// slow down in bar 2
t0 40 3 40 3 30
//  full  context, and  shaped  swell   on  notes ;bar  1
i 1 0     -0.75    .305 932.328 932.328 np4 0     .61   0.2
i 1 0.75  -0.125   .153 880.0   pp5     np4 pp4   .0305 0.5
i 1 0.875 0.125    .153 987.767 pp5     0   pp4   .0305 0.5
i 1 1     -0.75    .305 830.609 830.609 np4 0     .61   0.2
i 1 1.75  -0.125   .153 783.991 pp5     np4 pp4   .0305 0.5
i 1 1.875 0.125    .153 880.0   pp5     0   pp4   .0305 0.5
i 1 2.0   -0.25    .244 739.969 739.969 np4 0     .305  0.75
i 1 2.25  -0.25    .214 698.456 pp5     np4 pp4   .0153 0.25
i 1 2.5   -0.25    .183 659.255 pp5     np4 pp4   .0305 0.25
i 1 2.75  0.25     .244 554.365 pp5     0   pp4   .122  0.75
// bar 2
i 1 3     -0.75  .458 932.328 932.328 np4 0   .366 0.85
i 1 3.75  -0.125 .153 1046.5  pp5     np4 pp4 .153 0.5
i 1 3.875 0.125  .153 987.767 pp5     0   pp4 .153 0.7
i 1 4     2      .244 932.328 932.328 0   0   .305 0.4
e
</CsScore>
</CsoundSynthesizer>
