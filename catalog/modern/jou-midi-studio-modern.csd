<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-midi-studio-modern.csd: A Studio with Mixer and Inserts
// Steven Yi. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// signal routing

connect "Saw", "out", "SawBody", "in"
connect "SawBody", "out", "Mixer", "in1"
connect "Square", "out", "Mixer", "in2"

// enable always on instruments

alwayson "SawBody"
alwayson "Mixer"

// USER DEFINED OPCODES - These are used as Effects within the Mixer

opcode FeedbackDelay(ain:a, delaytime:i, ifeedback:i):a
  setksmps 1

  afeedback:a init 0

  sig:a = ain + afeedback

  afeedback = delay(sig * ifeedback, delaytime)

  xout ain + afeedback

endop

// instrument definitions
instr 1999       // the end
  event_i "e", 0, 11
endin

instr 1          // Automation - set value

  Sparam:S = p4  // name of parameter to control
  val:i = p5     // value
  counter:k = 0

  if (counter == 0) then
  chnset k(val), Sparam
  turnoff
  endif

endin

instr 2          // Automation instrument

  Sparam:S = p4  // name of parameter to control
  istart:i = p5  // start value
  end:i = p6     // end value

  sig:k = line:k(istart, p3, end)

  chnset sig, Sparam

endin

// The per-note signal block of the Saw instrument
instr Saw

  pch:i = cpspch(p4)
  amp:i = p5

  env:k = linsegr:k(0, 0.05, 1, 0.05, 0.9, 0.1, 0)
  env = env * amp
  aout:a = vco2(env, pch)

  outleta "out", aout

endin

// The always-on signal block of the Saw instrument
instr SawBody

  aout:a = inleta("in")

  cutoff:k = chnget:k("sawBodyCutoff")

  aout = moogladder(aout, cutoff, 0.07)

  outleta "out", aout

endin

// The per-note signal block of the Square instrument
instr Square

  pch:i = cpspch(p4)
  amp:i = p5

  env:k = linsegr:k(0, 0.05, 1, 0.05, 0.9, 0.1, 0)
  filtenv:k = linsegr:k(0, 0.05, 1, 0.05, 0.5, 0.1, 0)

  aout:a = vco2(1, pch, 10)
  aout = lpf18(aout, pch * 2 + (pch * 8 * filtenv), 0.99, 0.8)

  aout = aout * env * amp

  outleta "out", aout

endin

// Mixer for the project
instr Mixer

  in1:a = inleta("in1")
  in2:a = inleta("in2")

  // reading in values for automatable parameters
  fader1:k = chnget:k("fader1")
  fader2:k = chnget:k("fader2")

  pan1:k = chnget:k("pan1")
  kpan2:k = chnget:k("pan2")

  // Applying feedback delay, fader, and  panning for the Saw instrument
  in1 = FeedbackDelay(in1, 0.5, 0.4)
  in1 = in1 * fader1
  Left1:a, Right1:a pan2 in1, pan1

  // Applying fader and panning for the Square instrument
  in2 = in2 * fader2
  Left2:a, Right2:a pan2 in2, kpan2

  // Mixing signals from instruments together to "Master Channel"
  Left:a = sum:a(Left1, Left2)
  Right:a = sum:a(Right1, Right2)

  // Global Reverb for all Instruments
  level:i = 0.7
  fco:i = 3000
  Left, Right reverbsc Left, Right, level, fco

  // Output final audio signal
  outs Left, Right

endin
</CsInstruments>
<CsScore>
i 1999  0 11  // stops after 11 seconds
i "Saw" 0 .25 8.00 .5
i .     + .   8.02 .
i .     + .   8.03 .
i .     + .   8.05 .

i "Saw" 4 .25 8.00 .5
i .     + .   8.02 .
i .     + .   8.03 .
i .     + .   8.05 .

i "Square" 0 .25 6.00 .5
i .        1 .   6.00 .5
i .        2 .   6.00 .5
i .        3 .   6.07 .5
i .        + .   6.07 .5

i "Square" 4 .25 6.00 .5
i .        5 .   6.00 .5
i .        6 .   6.00 .5
i .        7 .   5.07 .5
i .        + .   5.07 .5

// Initializing values for automatable parameters
i 1 0 .1 "fader1"        1
i 1 0 .1 "pan1"          0
i 1 0 .1 "fader2"        1
i 1 0 .1 "pan2"          .75
i 1 0 .1 "sawBodyCutoff" 1000

// Setting values for automatable parameters
i 2 0 1 "sawBodyCutoff" 1000 8000
i 2 4 1 "sawBodyCutoff" .    .

i 2 4 4 "fader1" 1  .5
i 2 4 1 "pan1"   0  1
i 2 0 4 "fader2" .4 1
i 2 4 4 "fader2" 1  .4

// extend score so effects have time to fully process
</CsScore>
</CsoundSynthesizer>
