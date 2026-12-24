<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bouncing-noise-modern.csd: Noise That Repeats Itself
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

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
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1

  amp:i = 30
  cps:i = cpsmidinn(p4)
  cps1:i = cps * 1.1649432            // center frequencies for bank
  cps2:i = cps1 * 1.1649432           // of filters
  cps3:i = cps2 * 1.1649432
  arnd:a = rand:a(amp, -1)            // white noise
  flt1:a = reson(arnd, cps1, (50), 1) // bank 'o filters
  flt2:a = reson(flt1, cps2, (50), 0)
  flt3:a = reson(flt2, cps3, (50), 0)
  fltbk:a = balance(flt3, arnd)       // rescale the output
  cf1:k = oscil1(0.0, cps, (5.0), 5)  // vary the center frequency
  cfval:k = cps + cf1
  bw1:k = oscil1(0.0, 50, (5.0), 5)   // and the bandwidth
  bwval:k = cps + bw1
  flt4:a = reson(fltbk, cfval, bwval, 0) // on this last filter
  bal:a = balance(flt4, arnd)         // rescale it again
  dur:i = 0.01                        // initialize for rapid repetition
  ncr:i = 16
  ncval:i = 100 / (5.0)

reset:
  timout 0.0, dur, contin             // top of the loop

  ncr = ncr + ncval                   // increment counter
  dur = table:i(ncr, 2, 0, 1)         // access the table
  reinit reset                        // reinitialize to allow timout to play again

contin:
  idr:i = dur                         // check to see how long idur is

  if idr <= 0.005 igoto env           // pass the signal out, else
  idr = 0.005                         // set the duration to .005

  // dynamic envelope for each iteration
env:
  sig:a = linen:a(bal, idr * 0.8, idr, idr * 0.2)
  rireturn                            // return to top of loop

  imax:i = 10 * p5 / 127
  gate:k = linenr:k(imax, 0, 1, 0.01)
  outall sig * gate

endin
</CsInstruments>
<CsScore>
// CRICKETS SCORE GARTH MOLYNEUX
//          p3 = duration        p4 = amplitude
// p5 = PITCH IN PCH
// p6 = BAND WIDTH FOR FIXED RESONS

// SINE WAVE

// LINEAR RISE

// EXPONENTIAL RISE

// ATTACK FUNCTION

// LINEAR FALL

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .000305
i 1 0.6 0.66 55 .000244
i 1 1.2 0.66 60 .000275
i 1 1.8 0.66 63 .000259
i 1 2.4 0.66 67 .00029
i 1 3   0.66 72 .000336
i 1 3.6 0.66 70 .000275
i 1 4.2 1.32 67 .000244
i 1 5.4 3    48 .000259
i 1 5.4 3    60 .000259
i 1 5.4 3    63 .000259
i 1 5.4 3    67 .000259
e
</CsScore>
</CsoundSynthesizer>
