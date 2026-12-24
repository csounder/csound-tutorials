<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-phillipsdelay1-modern.csd: Delay in Three Steps
// Dave Phillips. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // simple sine

// dlaydemo.orc - demonstrates delay with a swept oscil
// dave phillips

// gaSend is the input to the delay line instr
gSend@global:a init 0              // we want initialized clean

instr 01                           // a simple oscil instrument -----------------------------

  dur:i = p3                       // duration of note
  amp:i = p4                       // amplitude of oscil
  strt:i = p5                      // start freq of oscil sweep
  end:i = p6                       // end freq of oscil sweep
  gate:i = 0.05                    // gate times for linen
  ifn:i = 1                        // function table for sine

  Sweep:a = line:a(strt, dur, end) // generate sweep control sig
  Sig:a = oscil:a(amp, Sweep, ifn) // generate swept sine tone
  Dir:a = linen:a(Sig, gate, dur, gate) // de-click

  gSend = Dir
  outs1 Dir                        // direct sound out the left channel
endin

instr 101                          // simple delay line ---------------------------------

  dlatim:i = p4                    // p4 determines the delay time

  aDelay:a = delay(gSend, dlatim)  // delay it
  outs2 aDelay                     // delayed sound out the right channel
endin

instr 102                          // delay line with one tap ------------------------------------

  igain:i = p4                     // gain of final delay out relative to tap
  tap1:i = p5                      // p5 is delay time of tap
  dlatim:i = p6                    // p6 determines the final delay time

  aDelay:a delayr dlatim           // final delay
  Tap:a = deltap(tap1)             // delay tap
  delayw gSend                     // delay line input

  Mix:a = Tap + (aDelay * igain)
  outs2 Mix                        // delayed sound out the right channel
endin
</CsInstruments>
<CsScore>
// dlaydemo.sco - let's hear it

//p1  p2 p3 p4   p5  p6
i 101 0  26 5  // initialize the delay line
i 1   0  20 .702 100 1000  // play a note

i 102 30 26 .75  2.5  5  // initialize tapped delay line
i 1   30 20 .491 1000 100  // play a note
e
</CsScore>
</CsoundSynthesizer>
