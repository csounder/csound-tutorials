<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-note-cluster-maker-modern.csd: Clusters of Notes
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 8
nchnls = 2
0dbfs = 1

seed 0                                      // random number generators seeded from system clock
// fltk interface code
// label            | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                      // On/Off

// value display boxes     width | height | x |  y

// min  | max | exp | type |   disp      | width | height | x | y
gClusterFrq@global:k init 0.5               // Cluster Frequency, .1 to 10
gOctMin@global:k init 9                     // , 4 to 14
gOctMax@global:k init 12                    // Pitch Range (oct), 4 to 14
gSpread@global:k init 0.5                   // Event Spread, 0 to 10
gDurMin@global:k init 1                     // , 0.01 to 10
gDurMax@global:k init 3                     // Duration Range, 0.01 to 10
gPanSprd@global:k init 0.5                  // Panning Spread, 0 to 0.5
gGainMin@global:k init 0                    // , 0 to 1
gGainMax@global:k init 1                    // Gain Range, 0 to 1
gAttTim@global:k init 0                     // Attack Time, 0 to 0.5
// counters        min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gEvents@global:k init 3                     // Number of Events, 1 to 100

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65536, 10, 1)  // a sine wave
instr 1                                     // trigger cluster generator
  if gOnOff=0 then                          // if fltk on/off button is off...
  turnoff                                   // turnoff this instrument immediately
  endif                                     // end of conditional branching
  kTrigger:k = metro(gClusterFrq)
  schedkwhen kTrigger, 0, 0, 2, 0, 0.001    // trigger instr 2 for a very short time
endin

instr 2                                     // trigger events within a cluster
  ndx:k init 0                              // counter initial value
loop:                                       // point of code to leap back to
  amp:k = random:k(gGainMin, gGainMax)      // amplitude
  kstart:k init 0                           // initial start time
  oct:k = random:k(gOctMin, gOctMax)        // pitch random range
  kpan:k = random:k(0.5 - gPanSprd, 0.5 + gPanSprd) // panning random range
  dur:k = random:k(gDurMin, gDurMax)        // duration random range
  // p4    p5    p6
  event "i", 3, kstart, dur, amp, oct, kpan // trigger note event in instr 2
  kstart = random:k(0, gSpread)             // RANDOM START TIME - RANGE DEFINED BY FLTK 'Spread' SLIDER VALUE
  loop_lt ndx, 1, gEvents, loop             // loop back to label until incrementing counter reaches number of events defined
  turnoff                                   // turnoff this instrument immediately
endin

instr 3                                     // sound producing instrument
  env:a = expseg:a(0.001, 0.005 + (p3 * i(gAttTim)), 1, (p3 * (1 - i(gAttTim))) - 0.005, 0.001) // create amplitude envelope
  sig:a = oscili:a(0.2 * env * p4, cpsoct(p5), gsine) // audio oscillator
  outs (sig * p6) * 3.3, (sig * (1 - p6)) * 3.3 // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
