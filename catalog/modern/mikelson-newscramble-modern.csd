<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newscramble-modern.csd: Scrambler
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Orchestra
// Scrambler by Hans Mikelson

// Select random sections from a file and loop them a few times.

instr 1

  rlps:i = p4                              // Max random loops
  rdr1:i = p5                              // Max random duration
  rdr2:i = p6                              // Minimum duration
  roff:i = p7                              // Max random offset
  panl:i = sqrt(p8)                        // Pan left
  panr:i = sqrt(1 - p8)                    // or right

  dur:i = rnd(rdr1) + rdr2                 // Initial random duration
  offs:i = rnd(roff)                       // Initial random offset
  nloops:i = rnd(rlps)                     // Initial random loops

  icount:i = 0                             // Count starts at zero

  dclk:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // Overall declick

loop:                                      // Reinit loop here
  aenv:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Segment declick
  sig:a = diskin:a("hamlet.aif", 1, offs)  // Read in the sound
  aout:a = sig * aenv                      // Declick the segment

  timout 0, dur, cont1                     // If time isn't up goto cont1
  icount = icount + 1                      // Count number of segments
  if (icount <= nloops) igoto next         // if (Count>NLoops) then
  icount = 0                               // Reset count to zero
  nloops = rnd(rlps)                       // Get next random loops
  dur = rnd(rdr1) + rdr2                   // Get next random duration
  offs = rnd(roff)                         // Get next random offset
next:                                      // Endif

  reinit loop                              // Reinit up to loop

cont1:                                     // Arrive here before timeout

  outs aout * dclk * panl, aout * dclk * panr // Overall declick, pan and output

endin
</CsInstruments>
<CsScore>
// Score
//  Sta Dur Loops Dur Dur2 Offs Pan
i 1 0   16  16    .1  .02  2    1
i 1 0   16  16    .1  .02  2    0
</CsScore>
</CsoundSynthesizer>
