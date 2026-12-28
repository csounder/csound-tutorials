<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-imitative-additive-modern.csd: Imitative Additive Synthesis
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Imitative Additive Synthesis
// by Joachim Heintz, March 2011, an example for CsoundQt.
// Described in "Mimesis and Shaping - Imitative Additive Synthesis in Csound",
// Linux Audio Conference 2011.
// Here without the panel of CsoundQt and without the live input, and each key
// makes its own analysis.

seed 0

gfftsiz@global:i = 1024                              // fft size
govlap@global:i = gfftsiz / 4                        // overlap

gamps@global:i = ftgen(0, 0, gfftsiz / 2 + 1, 2, 0)  // table for bin amps
gampcpy@global:i = ftgen(0, 0, gfftsiz / 2 + 1, 2, 0) // needed for the TabIndxNMax_k opcode
gfreqs@global:i = ftgen(0, 0, gfftsiz / 2 + 1, 2, 0) // table for bin freqs
gmaxindc@global:i = ftgen(0, 0, gfftsiz / 2 + 1, 2, 0) // indices for temporal maxima of giamps
gsine@global:i = ftgen(0, 0, 2^10, 10, 1)

gsnd1@global:i = ftgen(1, 0, 0, 1, "fox.wav", 0, 0, 1)
gsnd2@global:i = ftgen(2, 0, 0, 1, "BratscheMono.wav", 0, 0, 1)
gsnd3@global:i = ftgen(3, 0, 0, 1, "Gong.aif", 0, 0, 1)
gsnd4@global:i = ftgen(4, 0, 0, 1, "glass.aif", 0, 0, 1)

opcode TabMinVal_k(ift:i, iftlen:i):k
  minval:k = tab:k(0, ift)
  ndx:k = 1
loop:
  val:k = tab:k(ndx, ift)
  minval = (val < minval ? val : minval)
  loop_lt ndx, 1, iftlen, loop
  xout minval
endop

opcode TabMaxValIndx_k(ift:i, iftlen:i, strt:k, shft:k):(k, k)
  // returns the maximum value of a function table and its index
  ndx:k = strt
  resultindx:k = strt
  resultval:k = tab:k(strt, ift)                     // first value in the table as comparison
loop:
  val:k = tab:k(ndx, ift)
  if val > resultval then
  resultindx = ndx
  resultval = val
  endif
  loop_lt ndx, shft, iftlen, loop
  xout resultval, resultindx
endop

opcode TabIndxNMax_k(ftsrc:i, srclen:i, ftcpy:i, ftdest:i, howmany:k):void
  // writes the indices of the khowmany largest values of iftsrc into iftdest
  // bin 0 is omitted
  tablecopy ftcpy, ftsrc                             // leave iftsrc (the amp table) untouched
  kmin:k = TabMinVal_k(ftcpy, srclen)
  writindx:k = 0
loop:
  val:k, ndx:k TabMaxValIndx_k ftcpy, srclen, 1, 1
  tabw kmin - 1, ndx, ftcpy                          // replace this maximum by kmin-1
  tabw ndx, writindx, ftdest
  loop_lt writindx, 1, howmany, loop
endop

ghop@global:k init 0

instr 10                                             // one key: look, choose, and send the partials out
  cps:i = p4                                         // Pitch: 261.63 is the pitch of the recording
  amp:i = p5                                         // Loudness
  sound:k init 1                                     // Sound, 1 to 4: voice | viola | gong | glass
  kpos:k init 0.2                                    // Position in the recording, 0 to 1
  kmode:k init 0                                     // Next key, 0 to 2: same place | anywhere | a step further
  parts:k init 30                                    // How many partials, 1 to 80
  skip:k init 0                                      // Skip the strongest, 0 to 20
  stretch:k init 1                                   // Keyboard stretch, 0 to 2
  fdev:k init 0                                      // Random frequency in cents, 0 to 200
  adev:k init 0                                      // Random level in dB, 0 to 24
  ddev:k init 0                                      // Random duration in percent, 0 to 200
  snd:i = limit:i(round:i(i(sound)), 1, 4)
  imode:i = round:i(i(kmode))
  ghop init (imode == 2 ? frac(i(ghop) + 0.061):i(ghop))
  ipos:i = (imode == 0 ? i(kpos) : (imode == 1 ? rnd(1) : frac(i(kpos) + i(ghop))))
  len:i = ftlen(snd) / ftsr(snd)
  mult:i = 2^(logbtwo(cps / 261.6256) * i(stretch))
  dur:i = p3
  done:k init 0
  fsnd:f = pvstanal:f(0, 1, 1, snd, 0, 0, limit:i(ipos * len, 0, len - 0.1), gfftsiz, govlap, 0)
  if done == 0 then
  written:k = pvsftw(fsnd, gamps, gfreqs)
  if written == 1 then
  all:k = limit:k(int(parts) + int(skip), 1, 100)
  TabIndxNMax_k gamps, gfftsiz / 2 + 1, gampcpy, gmaxindc, all
  ksum:k = 0
  ndx:k = int(skip)
  while ndx < all do                                 // the sum of the levels, for scaling
  bin:k = tab:k(ndx, gmaxindc)
  ka:k = tab:k(bin, gamps)
  ksum += ka
  ndx += 1
  od
  ndx = int(skip)
  while ndx < all do                                 // one event for each partial
  bin = tab:k(ndx, gmaxindc)
  ka = tab:k(bin, gamps)
  kf:k = tab:k(bin, gfreqs)
  ka = ka * ampdb(rnd31:k(adev, 0)) / (ksum + 0.0001)
  kf = abs(kf) * mult * cent(rnd31:k(fdev, 0))
  kd:k = dur * 2^(rnd31:k(ddev, 0) / 100)
  event "i", 100 + int(12 * logbtwo(cps / 440) + 69.5) / 1000, 0, kd, ka * amp, kf, rnd31:k(0.5, 0) + 0.5
  ndx += 1
  od
  done = 1
  endif
  endif
  rel:k = release()
  if rel == 1 then
  turnoff2 100 + int(12 * logbtwo(cps / 440) + 69.5) / 1000, 4, 1
  endif
endin

instr 100                                            // one partial
  part:a = poscil:a(p4, p5, gsine)
  env:a = madsr:a(0.01, 0.1, 0.8, 0.6)
  aL:a, aR:a pan2 part * env, p6
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 10 .1 3 261.63 .8
i 10 4  1 261.63 .6
i 10 5  1 329.63 .7
i 10 6  1 392    .8
i 10 7  4 523.25 .8
i 10 12 5 130.81 .8
i 10 12 5 196    .8
i 10 12 5 293.66 .8
e
</CsScore>
</CsoundSynthesizer>
