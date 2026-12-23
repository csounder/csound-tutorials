<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// neubaecker-algocomp-modern.csd: A Fractal that Composes
// Peter Neubaecker. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, -10, 1, 0.5, 0.1, 0.2, 0.3)

// orchestra

// Initialisaton
gndex@global:i = 0          // Index for instrument instances
zakinit 1, 300              // Create zak table space
gampoffs@global:i = 100     // zak table offsets for parameters
gcpsoffs@global:i = 200
gwave@global:i = 1

instr 1                     // example event generating instrument: a simple fractal loop
  ihold                     // Run forever
  cnt:i = 12                // No. of instances allocated in score
  indx:k init 0.5
  kx1:k init 0
  kx2:k init 0
  dur:i = 1.5
  speed:i = 6
  time:k = phasor:k(speed)  // Timer for event generation
  trig:k = trigger(time, 0.5, 0)
  if (trig < 0.5) goto noevent
  kx1 = kx1 * kx1 - 1.74    // Some simple fractal
  kx2 = kx2 * kx2 - 1.7499  // parameter generation
  amp:k = 0.05 + (kx2 + 2) / 4 * 0.9
  cps:k = 200 + 100 * kx1 / 2
  zkw dur, indx             // Write duration as start trigger
  zkw amp, gampoffs + indx  // and parameters for new note
  zkw cps, gcpsoffs + indx  // to zak table
  indx = indx + 1           // Cycle through available
  indx = (indx > cnt ? 0.5 : indx) // instrument instances
  // as allocated in score
noevent:
endin

instr 2                     // sound generating instrument
  ihold                     // Run forever
  ndex:i = gndex + 0.5      // Assign unique instance index
  gndex = gndex + 1         // for individual parameter reading
  amp0:k init -1
  newdur:k init -1
  igoto inactive            // Don't init before being called
  if (amp0 < 0) goto inactive
newinit:                    // new init at each call
  dur:i = i(newdur)         // Get duration from zak table value
  ziw -1, ndex              // and reset start trigger in zak table
  amp0 init 1               // kamp0 will inactivate instrument
  amp0 = linseg:k(1, dur - 0.02, 1, 0.02, 0) // after given duration when kamp0 < 0
  // (HAS TO BE ramped down at end!)
  // ; Usual initialisation and
  // sound generating code goes here...
  amp1:k = zkr(gampoffs + ndex) // Get parameters from zak table
  cps:k = zkr(gcpsoffs + ndex) // instead of p-fields
  env:k = expon:k(1, 1, 0.01)
  kamp:k = 0.61 * amp0 * amp1 * env
  aamp:a = interp(kamp)
  sig:a = oscili:a(aamp, cps, gwave)
  outs sig, sig
inactive:
  newdur = zkr(ndex)        // Check for new start
  if (newdur <= 0) goto resume
  reinit newinit            // and reinitialize if new
resume:
endin
</CsInstruments>
<CsScore>
// SCORE

f 0 60  // run for ... seconds

i 1 0 1  // start realtime composing instrument

i 2.01 0 1  // some instances of sound instruments
i 2.02 0 1  // allocate sufficient instances
i 2.03 0 1  // for overlapping notes
i 2.04 0 1
i 2.05 0 1  // cave: fractional part of instrument number
i 2.06 0 1  // is necessary for allocation
i 2.07 0 1  // of multiple instances with ihold
i 2.08 0 1
i 2.09 0 1
i 2.10 0 1
i 2.11 0 1
i 2.12 0 1

e
</CsScore>
</CsoundSynthesizer>
