<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drunk-walk-modern.csd: Drunk Walk on a Pentatonic Scale
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// INITIAL INDEX VALUE (FROM WHERE IN THE giscale TABLE WE WILL BEGIN READING FROM)
gindex@global:i = 5

// table storing PCH values used in the drunk walk
// 0   1    2    3    4    5    6    7    8    9    10   11   12   13   14   15
gscale@global:i = ftgen(0, 0, 32, -2, 6.00, 6.03, 6.05, 6.07, 6.10, 7.00, 7.03, 7.05, 7.07, 7.10, 8.00, 8.03, 8.05, 8.07, 8.10, 9.00)

instr 10                                // gui
  trig:k = metro(10)
  if (trig == 1) then
  gBoundary@global:k init 0             // Boundary rule, 0 to 2: None | Bounce | No Repeats
  gTrigFreq@global:k init 2.01          // Speed of walk, 0.1 to 20
  goutgain@global:k init 0.5            // Output gain, 0 to 1
  endif
endin

instr 1                                 // note triggering instrument
  ktrigger:k = metro(gTrigFreq)         // create a metronome of momentary '1's

  // trigger | mintim | maxnum | insnum | when | kdur
  schedkwhen ktrigger, 0, 0, p1 + 1, 0, 0.01 // trigger next instrument metronomically
endin

instr 2                                 // process drunk walk
  step:i = random:i(0, 2)               // step value set to random float between 0 and 2
  step = (int(step) * 2) - 1            // istep WILL BE EITHER 1 OR -1
  index:i = gindex + step               // add random value to old index value

  if gBoundary != 1 goto SKIP1          // if boundary mode is set to 'bounce'
  if index == -1 then                   // if index pushes below boundary...
  index = 1                             // ...set to one above minimum
  elseif index == 16 then               // if index pushes beyond boundary...
  index = 14                            // ...bounce to one below boundary
  endif                                 // end of conditional branching
  goto SKIP2                            // goto label
SKIP1:
  index = limit:i(index, 0, 15)         // limit index value within table limits
  if index == gindex && gBoundary == 2 goto SKIP3 // no repeats
SKIP2:                                  // label
  turnoff2 3, 1, 1                      // turnoff 'old' note to prevent polyphony
  // i   strt  dur   p4
  event_i "i", p1 + 1, 0.01, 8, gindex  // play a note using next instrument
SKIP3:                                  // label
  gindex = index                        // global index (used as the 'old' index value for comparison in next performance pass)

  turnoff                               // turn this instrument off
endin

instr 3
  pch:i = table:i(p4, gscale)           // read PCH value from table using index
  env:a = linsegr:a(0, 0.005, 1, p3 - 0.105, 1, 0.1, 0) // amplitude envelop with release stage
  plk:i = random:i(0.1, 0.3)            // slightly randomize pluck position
  sig:a = wgpluck2(0.98, 1, cpspch(pch), plk, 0.6) // plucked string physical model
  sig = sig * env * goutgain            // scale audio signal using amplitude envelope and output gain slider
  outs sig, sig                         // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 10 0 36  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
