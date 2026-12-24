<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-crickets-modern.csd: Crickets
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 512, 5, .001, 512, 1)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 128, .95, 128, .7, 257, 1)
Tab5@global:i = ftgen(5, 0, 512, 7, 1, 512, 0)

// CRICKETS        Repeating Note Orchestra
// Designed by Garth Molyneux
// University of Texas at Austin Computer Music Studio
// p6     =        bandwidth for fixed resons
instr 1
  amp:i = p4
  cps:i = cpspch(p5)
  cps1:i = cps * 1.1649432           // center frequencies for...
  cps2:i = cps1 * 1.1649432          // ...bank of filters
  cps3:i = cps2 * 1.1649432

  arnd:a = rand:a(amp, -1)           // white noise
  flt1:a = reson(arnd, cps1, p6, 1)  // bank of filters
  flt2:a = reson(flt1, cps2, p6, 0)
  flt3:a = reson(flt2, cps3, p6, 0)
  fltbk:a = balance(flt3, arnd)      // rescale the output

  cf1:k = oscil1(0, cps, p3, 5)      // vary the center freq...
  cfval:k = cps + cf1
  bw1:k = oscil1(0, p6, p3, 5)       // ...and the bandwidth
  bwval:k = cps + bw1
  flt4:a = reson(fltbk, cfval, bwval, 0) // on this last filter...
  bal:a = balance(flt4, arnd)        // ...rescale it again

  dur:i = 0.01                       // init for rapid repetition
  ncr:i = 16
  ncval:i = 100 / p3
reset:
  timout 0, dur, contin              // top of the loop
  ncr = ncr + ncval                  // increment counter
  dur = table:i(ncr, 2, 0, 1)        // access the table
  reinit reset                       // reinitialize to allow...
contin:                              // ...timout to play again
  idr:i = dur
  if idr <= 0.005 igoto env          // HOW LONG IS idur?
  idr = 0.005                        // pass the signal out...
env:                                 // ...else set dur to .005
  sig:a = linen:a(bal, idr * 0.8, idr, idr * 0.2) // DYNAMIC ENV FOR EACH iter
  rireturn                           // return to top of loop
  outall sig / 41478
endin
</CsInstruments>
<CsScore>
//  CRICKETS        Score for Repeating Note Orchestra by Garth Molyneux
// sine wave
// linear rise
// exponential rise
// attack function
// linear fall
//  CRICKETS        p4     p5       p6
//                  amp    pch      bw
i 1 0  5 30 12.00 50
i 1 5  5 30 11.00 100
i 1 10 5 30 10.00 150
e
</CsScore>
</CsoundSynthesizer>
