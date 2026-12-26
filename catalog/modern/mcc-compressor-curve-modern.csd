<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-compressor-curve-modern.csd: Draw the Compressor's Curve
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  kthresh:k init 0.143                  // Threshold, 0 to 1
  kcomp:k init 0.25                     // Compress, 0 to 1
  kcurve:k init 2.6                     // Curve, -20 to 20
  kceil:k init 0                        // Ceiling, 0 to 1
  att:k init 0.3                        // Attack, 0.01 to 1
  rel:k init 0.3                        // Release, 0.01 to 1
  smooth:k init 0.1                     // Smoothing, 0.01 to 1
  PreGain:k init 2.4                    // Pre-gain, 0.5 to 10
  ksense:k init 3                       // Sensitivity, 1 to 10
  mix:k init 1                          // Mix, 0 to 1
  lev:k init 0.5                        // Level, 0 to 5

  peg:k = metro(2)                      // maximum rate at which table will be rebuilt upon receipt of changes to Threshold, Compress, Curve or Ceiling
  if peg == 1 then
  if changed(kthresh, kcomp, kcurve, kceil) == 1 then
  reinit REBUILD_TABLE
  endif
  endif
REBUILD_TABLE:
  icurve:i = i(kcurve)
  ithresh:i = i(kthresh)
  TabLen:i = 4096
  threshi:i = int(TabLen * ithresh)     // threshold as a table point x value
  rem:i = TabLen - threshi              // remainder table points
  iceil:i = i(kceil)
  rem1:i = int(rem * (1 - iceil))
  rem2:i = rem - rem1
  icomp:i = i(kcomp)
  gTransferFunc@global:i = ftgen(1, 0, TabLen, 16, 0, threshi, 0, ithresh * icomp, rem1, icurve, 1, rem2, 0, 1)
  chnset "tablenumber(1)", "table"

  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL
  // aL,aR diskin2 "ClassicalGuitar.wav",1,0,1

  aFollow:a = follow2((aL + aR) * PreGain, att, rel)
  // aFollow pow aFollow,0.5
  kRMS:k = downsamp(aFollow)

  // apply transfer function
  Map:a = table:a(aFollow, gTransferFunc, 1) // read transfer function value
  aDiff:a = 1 + (Map - aFollow)         // divergence from flat dynamic response
  aDiff = pow:a(aDiff, ksense)          // raising to a power greater than 1 increases range of change: greater attenuation, greater amplification
  aDiff = tone(aDiff, 1 / smooth)       // smoothing. This is in addition to the attack and release parameters used in the follow2 opcode but may produce nicer smoothing. Reduce this value for greater smoothing, increase it for less.
  DynL:a = aL * aDiff                   // apply dynamic change
  DynR:a = aR * aDiff
  MixL:a = ntrpol:a(aL, DynL, mix)      // dry / wet mix
  MixR:a = ntrpol:a(aR, DynR, mix)
  outs (MixL * lev) * 3.4, (MixR * lev) * 3.4 // send audio to outputs

  // display
  if metro(ksmps * 0.5) == 1 then
  kx:k = limit:k(kRMS, 0, 1)            // limit x position
  ky:k = table:k(kx, gTransferFunc, 1)  // derice y position (0 to 1)
  Smsg:S = sprintfk("pos(%d, %d)", 297 + int(kx * 80), 7 + (80 - int(ky * 80))) // create message string
  chnset Smsg, "Dot"                    // send message string to gentable widget
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
