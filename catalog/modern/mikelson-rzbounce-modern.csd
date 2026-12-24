<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rzbounce-modern.csd: A Ball between Two Walls
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)  // Square
Tab3@global:i = ftgen(3, 0, 256, 7, 1, 256, -1)  // Sawtooth
Tab4@global:i = ftgen(4, 0, 256, 7, -1, 128, 1, 128, -1)  // Triangle
Tab5@global:i = ftgen(5, 0, 1024, 8, -.8, 42, -.78, 400, -.7, 140, .7, 400, .78, 42, .8)  // Distortion

// saw-ramp transform rezzy synth
instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)                                    // convert to cycles/second
  rez:i = p7
  ynm1:a init 0                                         // initialize yn-1
  ynm2:a init 0                                         // & yn-2 to zero.
  kx:k init -p4
  kdx:k init p4 * 4 * fqc / sr
  kmax:k init p4

  klfo:k = oscil:k(0.9, 1, 1)                           // low frequency oscillator
  klfo = klfo + 1                                       // for triangle ramp transform.
  dx1:k = 4 * p4 * fqc / sr / klfo
  dx2:k = 2 * p4 * fqc / (sr - sr / 2 * klfo)

  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)  // amplitude envelope
  fco:k = expseg:k(10, 0.2 * p3, p6, 0.4 * p3, 0.5 * p6, 0.4 * p3, 0.1 * p6) // frequency sweep

  ka1:k = 100 / rez / sqrt(fco) - 1                     // ADJUST Q AND Fco FOR
  ka2:k = 1000 / fco                                    // coefficients A1 & A2.

  // bouncing ball algorithm-a ball bouncing between two parallel walls ie:pong
  newx:k = kx + kdx                                     // find next position

  if (newx <= kmax) goto next1                          // if next is beyond the top wall
  newx = kmax - dx2 * (dx1 - kmax + kx) / dx1           // then find the bounce position
  kdx = -dx2                                            // and downward slope.

next1:
  if (newx >= -kmax) goto next2                         // if next is beyond the bottom wall
  newx = -kmax + dx1 * (dx2 - kmax - kx) / dx2          // then find the bounce position
  kdx = dx1                                             // and upward slope.

next2:
  kx = newx

  axn:a = kx

  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2) // difference EQ. app.
  ynm2 = ynm1                                           // of differential EQ.
  ynm1 = ayn                                            // save yn-1 & yn-2.

  aout:a = ayn * aenv                                   // scale and output
  outs aout, axn

endin

// oscillator sync rezzy synth
instr 2

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)                                    // convert to cycles/second
  fqcs:i = cpspch(p5) * p8
  rez:i = p7
  ynm1:a init 0                                         // initialize yn-1
  ynm2:a init 0                                         // & yn-2 to zero.
  kxn:k init -p4
  kdx:k init p4 * 8 * fqc / sr
  kmax:k init p4
  syncm:k init -1
  syncs:k init -1

  aenv:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0) // amplitude envelope
  fco:k = expseg:k(10, 0.2 * p3, p6, 0.4 * p3, 0.5 * p6, 0.4 * p3, 0.1 * p6) // frequency sweep

  ka1:k = 100 / rez / sqrt(fco) - 1                     // ADJUST Q AND Fco FOR
  ka2:k = 1000 / fco                                    // coefficients A1 & A2.

  kxn = kxn + kdx                                       // find next position

  smprev:k = syncm                                      // watch master for transition
  syncm = oscil:k(1, fqc, 2)                            // FROM -1 TO 1 THEN RESET axn.
  kxn = ((smprev=-1) && (syncm=1) ? -kmax : kxn)

  ssprev:k = syncs                                      // watch slave for transition
  syncs = oscil:k(1, fqcs, 2)                           // FROM -1 TO 1 THEN RESET axn.
  kxn = ((ssprev=-1) && (syncs=1) ? -kmax : kxn)

  axn:a = kxn
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2) // difference EQ. app.
  ynm2 = ynm1                                           // of differential EQ.
  ynm1 = ayn                                            // save yn-1 & yn-2.

  aout:a = ayn * aenv                                   // scale and output
  outs aout, axn

endin
</CsInstruments>
<CsScore>
// Tables

// Score
t 0 400

// Saw Ramp Transform Sync
//Ins Sta Dur Amp  Pitch Fco  Q
i 1   0   4   .366 7.00  50   5
i 1   +   2   .366 7.07  1000 100

// Oscillator Sync
//Ins Sta Dur Amp  Pitch Fco Q  Ratio
i 2   6   2   .122 8.03  100 10 1.5
i 2   +   4   .122 8.00  100 10 2.01
i 2   .   1   .122 8.07  80  10 1.23
i 2   .   1   .122 8.05  70  10 1.20
i 2   .   1   .122 8.07  60  10 1.15
i 2   .   1   .122 8.05  50  10 1.1
</CsScore>
</CsoundSynthesizer>
