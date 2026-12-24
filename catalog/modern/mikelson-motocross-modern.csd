<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-motocross-modern.csd: Motocross
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab25@global:i = ftgen(25, 0, 1024, -5, 5000, 1024, 100)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)
Tab50@global:i = ftgen(50, 0, 1024, -5, .41, 50, .021, 206, .35, 56, .012, 200, .28, 56, .016, 200, .085, 56, .02, 200, .32)

// hans mikelson
// orchestra
// industrial loops
instr 4
  dur:i = p3
  iamp:i = p4 * 2
  fqc:i = cpspch(p5)
  plstab:i = p6
  rattab:i = p7
  ratrat:i = p8
  pantab:i = p9
  mixtab:i = p10
  lptab:i = p11
  kpan:k = oscil:k(1, 1 / dur, pantab)         // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)          // fading
  loop:k = oscil:k(1, 1 / dur, lptab)          // looping
  // kfc      expseg     .1, idur/2, 4, idur/2, .1      ; FQC CENTER
loop1:
  prate:k = oscil:k(1, ratrat / loop, rattab)  // pulse rate
  kamp:k = oscil:k(iamp, prate, plstab)        // amplitude pulse
  sig:a = rand:a(kamp)                         // noise source
  // aflt     butterbp   asig, ifqc*kfc, ifqc*kfc/4      ; BAND FILTER
  flt:a = butterbp(sig, fqc, fqc / 4)          // band filter
  aout:a = balance(flt, sig)                   // bring level back up
  // when the time runs out reinitialize
  timout 0, i(loop), cont1
  reinit loop1
cont1:
  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade
endin
</CsInstruments>
<CsScore>
// SCORE
// PULSE TABLES
// RATE TABLES
// PAN TABLES
// MIX TABLES
// LOOP TABLES
// GENERATE INDUSTRIAL LOOPS
//  STA DUR AMP  PITCH PULSTAB RTTAB RTRT PANTAB MIXTAB LOOP
i 4 0   32  .183 8.00  12      25    1    31     41     50
</CsScore>
</CsoundSynthesizer>
