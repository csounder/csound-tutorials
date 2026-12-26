<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-stretched-string-modern.csd: Stretched Like a Piano String
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                          | width | height | x | y

// switches                                     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 0                   // fltk/midi
gStrTun@global:k init 0                  // Stretched Octave Tuning On/Off

// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gnparts@global:k init 20                 // Number of partials, 1 to 100
gpartsOS@global:k init 0                 // Partials offset, 0 to 30
// value input boxes       min |  max  |  step   | type | width | height | x  | y
gstretch@global:k init 1.003             // Stretch, -9999 to 9999
// value display boxes   label  | width | height | x | y

// sliders        min | max | exp | type |  disp    | width | height | x | y
gbrite@global:k init 0.2                 // Attenuate higher partials, 0 to 100
gdamp@global:k init 5                    // Damping, 0 to 50
gattstr@global:k init 0                  // Attack stretch, 0 to 0.2
gdur@global:k init 12                    // Decay time, 1 to 30
grel@global:k init 0.5                   // Release time, 0.01 to 10
gfundfrq@global:k init 150               // Fundemental Frequency (FLTK), 20 to 8000
gvelsens@global:k init 1                 // Velocity Sensitivity (MIDI), 0 to 1
ggain@global:k init 1                    // Gain, 0.001 to 10

// instructions and info panel

// text boxes            type | font | size | width | height | x |  y

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gTTable@global:i = ftgen(1, 0, 128, -2, 12, 2, cpsmidinn(60), 60)
// user defined opcode used to form partial - this is done to allow recursion and a dynamic number of partials
opcode partial(dur:i, icount:i, nparts:i, damp:i, irel:i, attstr:i, fund:k, partsOS:k, stretch:k, brite:k):a
  // input args
  decay:i = dur / (1 + (((icount - 1)^2) * damp)) // decay time for this partial
  env:a = transeg:a(1, dur, 0 - (damp * icount), 0) // amplitude decay envelope for this partial
  att:a = expseg:a(0.001, (attstr * (nparts - icount)) + 0.0001, 1, 1, 1)
  arel:a = expsegr:a(1, irel / icount, 0.001) // amplitude release envelope for this partial
  cps:k = fund * (icount + partsOS) * (stretch^(icount - 1)) // derive fundemental frequency
  if abs(cps) <= sr / 2 then             // if frequency for this partial is below nyquist... (protection against aliasing)
  sig:a = oscil:a((0.1 * env * arel * att) / (1 + ((icount - 1) * brite)), cps, gsine) // ...create audio for partial
  else                                   // otherwise...
  sig = 0                                // ...mute this partial
  endif                                  // end of conditional
  if icount < nparts then                // if full complement of partials is not yet reached...
  mix:a = partial(dur, icount + 1, nparts, damp, irel, attstr, fund, partsOS, stretch, brite) // call udo again for the next partial
  endif                                  // end of conditional
  xout sig + mix                         // send mix of all audio back to the caller instrument
endop
instr 99                                 // sense fltk on/off button (always on)
  trig:k = changed(gOnOff)               // if button status has changed generate a momentary '1'
  if trig == 1 then                      // if trigger is '1'
  if gOnOff == 1 then                    // if button is on...
  event "i", 1, 0, -1                    // trigger a held note in instr 1
  else                                   // otherwise...
  turnoff2 1, 0, 1                       // turn off all instances of instr 1, allowing release segments to complete
  endif                                  // end of conditional
  endif                                  // end of conditional
endin

instr 100                                // update tuning table
  trig:k = changed(gstretch)
  if trig == 1 then
  reinit update
  endif
update:
  gTTable = ftgen(1, 0, 128, -2, 12, 1 + i(gstretch), cpsmidinn(60), 60)
  icount:i = 0                           // loop counter / table location
  ratio:i = 1                            // first ratio
  tablew ratio, 4, gTTable               // write first ratio to table
  icount = 1                             // loop counter / table location
loop:                                    // loop beginning
  ratio = ratio * ((1 + i(gstretch))^(1 / 12)) // derive ratio for this table location
  tablew ratio, icount + 4, gTTable      // write ratio value to table
  loop_le icount, 1, 12, loop            // CONDITIONALLY LOOP BACK TO LABEL 'loop' UNTIL ALL RATIOS (AS DEFINED BY 'Num.Grades') ARE COMPLETED
endin

instr 1
  MIDIActiveValue:i = 1                  // if MIDI activated
  MIDIflag:i = 0                         // if fltk activated
  mididefault MIDIActiveValue, MIDIflag  // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  if MIDIflag=1 then                     // if this is a MIDI note
  if i(gStrTun) == 1 then                // if stretched tuning has been chosen...
  icps:i = cpstuni(p4, 1)                // ...read CPS value transferred by the given function table
  else
  icps = cpsmidinn(p4)
  endif
  kcps:k init icps                       // read pitch (cycles per second form MIDI keyboard)
  iampmidi:i = i(gbrite) * p5 / 127      // read MIDI velocity
  brite:k = gbrite - (iampmidi * gvelsens) // create MIDI velocity dependent 'brightness' value. dependent also upon velocity sensitivity.
  elseif MIDIflag=0 then                 // otherwise (fltk)...
  kcps = gfundfrq                        // take fundemental frequency from fltk slider
  brite = gbrite                         // 'brightness' taken from solely fltk slider
  endif                                  // end of conditional branch
  dur:i = i(gdur)                        // note duration (decay time) taken from fltk slider
  icount:i = 1                           // initialise partial counter
  nparts:i = i(gnparts)                  // number of partials taken from fltk counter
  sig:a = partial(dur, icount, nparts, i(gdamp), i(grel), i(gattstr), kcps, gpartsOS, gstretch, brite)
  outall (sig * ggain) * 0.32
endin
</CsInstruments>
<CsScore>
i 99  0 14
i 100 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
