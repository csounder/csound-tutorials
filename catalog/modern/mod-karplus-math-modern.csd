<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-karplus-math-modern.csd: Karplus-Strong, Step by Step
// Russell Pinkston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Karplus Strong Algorithm Demonstration
// This is a crude implementation of the Karplus-Strong Plucked String Algorithm
// It simply fills a delay line with noise, then feeds the output through a tone
// filter and back into the delay line.  The pitch produced is determined by the
// length of the delay line, and the "pluck" effect caused by the lowpass filter
// in the feedback loop, which gradually removes the high frequencies from the
// noise, eventually leaving nothing but the fundamental frequency of the line.
// Study this to see how the basic algorithm works, but use Pluck in real life.
// RP
instr 1                         // roll your own pluck instrument
  amp:i = p4
  cps:i = cpspch(p5)            // desired pitch in PCH
  sig:a init 0                  // initialize asig variable
  kcount:k init 1 / cps * kr    // and loop counter (see below)

  // use a delay line of length 1/cps:

  del:a delayr 1 / cps          // delay of 1/cps seconds
  sig = tone(del, sr / 2)       // filter the output

  // but at the first k, fill the delay line with noise:

  if (kcount < 0) kgoto resume  // skip over after line filled
kloop:                          // loop to fill delay
  sig = rand:a(amp, -1)         // with white noise
  kcount = kcount - 1           // decrement loop counter

resume:
  delayw sig                    // delay line input (always get here)

  if (kcount >= 0) kgoto kloop  // loop only kcount times at start

  outall sig / 46152
endin

// Instrument 2 is also a straightforward implementation of K/S.
// But instead of pre-filling the delay line before the first output,
// we just inject noise during the first period (1/icps), then let
// the delay line ring. Sounds almost exactly the same. RP.

instr 2
  amp:i = p4
  cps:i = cpspch(p5)            // desired pitch in PCH

  timout 1 / cps, p3, skipover  // skip noise generation after 1 cycle
  anoise:a = rand:a(amp)
  kgoto resume
skipover:
  anoise = 0                    // zero noise variable after 1 cycle
resume:

  // use a delay line of length 1/cps:

  del:a delayr 1 / cps          // delay of 1/cps seconds
  sig:a = tone(del, sr / 2)     // filter the output

  delayw sig + anoise           // feed back asig into delay line

  outall sig / 46152
endin

// This is a more interesting instrument, with additional features.
// It's a variant of instr 2 which excites the line with a noise
// pulse with variable rise and decay times. This is no longer the
// genuine "Karplus/Strong Plucked String Algorithm," so purists will
// probably not wish to use it. ;) But it makes some cool sounds,
// ranging from quasi-bowed attacks, to a buzzy "jews harp" effects.
// It's also possible to generate sustained sounds, by continuing to
// feed some noise into the system, and to lowpass filter the noise,
// with alters the color of the sound. RP

instr 3
  amp1:i = p4
  cps:i = cpspch(p5)            // desired pitch in PCH
  rise:i = p6
  decay:i = p7
  amp2:i = (p8 == 0 ? 1 : p8)   // amp of sustained noise
  sust:i = (p8 == 0 ? 0 : p3)   // dur for sustained noise
  ifc:i = p9                    // lowpass cutoff freq
  findec:i = (p10 == 0 ? 0.2 : p10) // final decay of overall env

  // generate the gated noise excitation signal
  gate:a = expseg:a(1, rise, amp1, decay, amp2, sust, amp2)
  anoise:a = rand:a(gate)       // gated noise excitation
  if (ifc == 0) goto skip       // skip if no filtering wanted
  anoise = butterlp(anoise, ifc) // filter the noise
skip:

  // use a delay line of length 1/cps:

  del:a delayr 1 / cps          // delay of 1/cps seconds
  sig:a = tone(del, sr / 2)     // filter the output

  delayw sig + anoise           // feed back asig into delay line
  sig = linen:a(sig, 0.001, p3, findec)
  outall sig / 46152
endin
</CsInstruments>
<CsScore>
// tests of instrument 3
// try with very short noise pulse
//nn st dur amp   pch  plsrise plsdec amp2 ifc ifindec
i 3  0  2   35000 6.00 .0001   .001   100  0   0
i 3  +  .   .     5.06
i 3  +  .   39000 5.00
i 3  +  .   .     4.06
s
// try with longer rise and decay on noise pulse (quasi-bowed attack)
i 3 0 2 28000 6.00 .25 .1 100 0 .5
i 3 + . 18000 7.00
i 3 + . 15000 8.00
i 3 + . 10000 9.00
s
// try with a sustained noise pulse
i 3 0 4 30000 6.00 .25 .75 100 1000 .5
i 3 + . 20000 7.00 .   .   150 1500
i 3 + . 12000 8.00 .   .   .   2000
i 3 + . 10000 9.00 .   .   .   2500
s
// make a sustained chord
i 3 0   12    4000 6.00 4 2 100 1000 2
i 3 .01 11.99 3000 7.00 . . 120 1500
i 3 .03 11.97 3000 7.07 . . .   2000
i 3 .02 11.98 3000 8.03 . . .   2500
i 3 .07 11.93 4000 5.00 . . 100 1000
// add more notes
i 3 5    7    2000 6.00 5 2 100 1000
i 3 5.01 6.99 2000 8.00 . . 120 1500
i 3 5.03 6.97 3000 7.10 . . .   2000
i 3 5.02 6.98 3000 8.05 . . .   2500
// still more notes
i 3 9.5   2.5  3000 8.07 6    . 120 3000
i 3 10.53 1.47 3000 7.07 5.5  . .   2000
i 3 11    1    4000 8.03 6.25 . .   2500
e
</CsScore>
</CsoundSynthesizer>
