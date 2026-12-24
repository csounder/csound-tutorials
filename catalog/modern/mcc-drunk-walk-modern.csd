<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-drunk-walk-modern.csd: The Drunk Walk
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 8
nchnls = 2
0dbfs = 1

seed 0
// fltk interface code

// on | off | type | width | height | x | y | opcode | i | starttim | idur
gOnOff@global:k init 1                          // On/Off

// text boxes      itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font | align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gBoundary@global:k init 0
// general_text_settings   size | font | align | red | green | blue

// text boxes      type | font | size | width | height | x | y

// min   | max | step | type | width | height | x  | y
gstep@global:k init p5                          // Step, -1000 to 1000
gkindex@global:k init p4                        // Index, -1000 to 1000
// min  | max | exp | type | disp | width | height | x | y

// value display boxes     width | height | x |  y

// min  |   max | exp | type |    disp   | width | height | x | y
gTrigFreq@global:k init 2                       // Speed of Walk (Hz.), 0.1 to 20
goutgain@global:k init 0.5                      // Output Gain, 0 to 1

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// INITIAL INDEX VALUE (FROM WHERE IN THE giscale TABLE WE WILL BEGIN READING FROM)
giindex@global:i = 5
// table storing PCH values used in the drunk walk
// 0    1    2    3    4    5    6    7    8    9    10   11   12   13   14   15
gscale@global:i = ftgen(0, 0, 16, -2, 6.00, 6.03, 6.05, 6.07, 6.10, 7.00, 7.03, 7.05, 7.07, 7.10, 8.00, 8.03, 8.05, 8.07, 8.10, 9.00)

instr 1                                         // note triggering instrument
  if gOnOff=0 then                              // if fltk on/off button is off...
  turnoff                                       // turnoff this instrument immediately
  endif                                         // end of conditional branching
  ktrigger:k = metro(gTrigFreq)                 // create a metronome of momentary '1's
  // trigger | mintim | maxnum | insnum | when | kdur
  schedkwhen ktrigger, 0, 0, p1 + 1, 0, 0.01    // trigger next instrument metronomically
endin

instr 2                                         // process drunk walk
  step:i = random:i(0, 2)                       // step value set to random float between 0 and 2
  step = (int(step) * 2) - 1                    // istep WILL BE EITHER 1 OR -1
  index:i = giindex + step                      // add random value to old index value
  if i(gBoundary) == 0 then
  index = limit:i(index, 0, ftlen(gscale) - 1)  // limit index value within table limits
  elseif i(gBoundary) == 1 then                 // if boundary mode is set to 'bounce'
  if index < 0 then                             // if index pushes below boundary...
  index = 1                                     // ...set to one above minimum
  elseif index > ftlen(gscale) - 1 then         // if index pushes beyond boundary...
  index = ftlen(gscale) - 2                     // ...bounce to one below boundary
  endif                                         // end of conditional branching
  elseif i(gBoundary) == 2 then                 // if 'no repeats' chosen
  index = limit:i(index, 0, ftlen(gscale) - 1)  // limit index value within table limits
  if index == giindex then
  goto end
  endif
  endif
  turnoff2 3, 1, 1                              // turnoff 'old' note to prevent polyphony
  // i   strt   dur p4      p5
  event_i "i", p1 + 1, 0.001, 8, giindex, step  // play a note using next instrument
end:
  giindex = index                               // global index (used as the 'old' index value for comparison in next performance pass)
  turnoff
endin

instr 3

  pch:i = table:i(p4, gscale)                   // read PCH value from table using index
  env:a = linsegr:a(0, 0.005, 1, p3 - 0.105, 1, 0.1, 0) // amplitude envelop with release stage
  plk:i = random:i(0.1, 0.3)                    // slightly randomize pluck position
  sig:a = wgpluck2(0.98, 1, cpspch(pch), plk, 0.6) // plucked string physical model
  sig = sig * env * goutgain                    // scale audio signal using amplitude envelope and output gain slider
  outs sig, sig                                 // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
