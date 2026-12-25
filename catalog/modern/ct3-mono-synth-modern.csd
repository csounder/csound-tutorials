<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-mono-synth-modern.csd: A Mono Synth with Real Legato
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1.0, 0.2, 0.85, 0.15, 0.7, 0.1, 0.55, 0.05, 0.4, 0.0, 0.25, 0.0, 0.1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1.0, 0.3, 0.7, 0.25, 0.6, 0.2, 0.5, 0.1, 0.4, 0.05, 0.3, 0.0, 0.2)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1.0, 0.1, 0.9, 0.08, 0.7, 0.06, 0.5, 0.04, 0.3, 0.02, 0.1, 0.01, 0.05)

// MidiMonoSyn, Version A: 1 osc, 1 filter, pitch and vel portamento

// values for synthstate to keep track of what's happening

g1_active@global:k init 0 // *** global active notes counter
g1_synstate@global:k init 5
g1_frq@global:k init 440  // *** used to transmit note pitch in cps

instr 1                   // *** default midi controlled instrument

  relflag:k init 0

  // Control Env: should stay at one until release stage and then be less than one
  // This is only used to determine when we hit the release stage.
  // strt att  sus  rel end
  controlenv:k = linsegr:k(1, 0.001, 1, 0.01, 0)

  // Get the midi note number and transmit it
  frq:i = cpsmidinn(p4)
  g1_frq init frq

  // Turn the note on

  // Increment kactive and gk1_active on init pass only
  iactive:i = i(g1_active)
  iactive = iactive + 1
  g1_active init iactive

  // If this is the only active note, we have a new detached note
  synstate:i = 5
  synstate = (iactive == 1 ? 1 : synstate)
  synstate = (iactive > 1 ? 3 : synstate)
  g1_synstate init synstate

  // Synstate is updated by the main instr.

  // If the control env has dipped below 1, we're in the release stage.
  // Trigger the release flag, decrement active notes, and then wait to end.

  if ((controlenv >= 1) || (relflag == 1)) kgoto Continue

  // This section will only execute once.
  g1_active = g1_active - 1
  g1_synstate = (g1_active == 0 ? 5 : g1_synstate)

  // Flag that indicates we've already begun the release
  // Used above to make sure this happens once only
  relflag = 1

Continue:

endin

// dummy instruments to catch midi garbage on any other channels
// These are necessary so that other channels don't turn off the main instr

instr 128
endin

instr 130

  // Control variable initialization. Change these as desired

  // The stuff here can be turned into real time controls in later versions

  ampatt:i = 0.2
  ampdec:i = 0.3
  ampsus:i = 0.5
  amprel:i = 1.0
  ampmute:i = 0.005       // *** time to damp previous note

  detfrqprt:i = 0.001     // *** pitch portamento for non legato
  legfrqprt:i = 0.2       // *** pitch portamento time for legato

  volume:k init 0.61      // *** amp value for full velocity. ( 1 )

  // Variable initialization. This only happens once. Don't change these.

  ampenv:k init 0         // *** amp env starts at 0
  amprelenv:k init 0.001  // *** release env starts at 0 so we hear silence
  amp:k init 0.001        // *** final kamp ( either main env or rel env )
  frq:k init 440          // *** need some dummy starting pitch

  frqprt:i = 0.001        // *** meaningless initialization

  // Note, gk1_synstate tells us what is happening.
  // It only lasts for one kpass for new notes.

  // New Note section:

  // For a new detached note we need to restart the envelopes and the portamento ramps.
  // For a new legato note we restart the portamento ramps, but not the envelopes.

  // The reinit code only affects anything on a reinit pass, else it is ignored.
  // However the reinit section must also enclose the envelope code so it restarts.
  // When we are not actually reiniting, we pass through the envelope code as well.

  // Amp env section

  // if we are in a release stage, skip to release env section
  if (g1_synstate == 5 || g1_synstate == 6) kgoto ReleaseSection

  // If this is the first kpass of a new detached note, kgoto to the NewAmpEnv reinit
  // On all other passes we must continue to the AmpEnv section

  if (g1_synstate == 1) kgoto NewAmpEnv
  kgoto AmpEnv

  // The reinit section. We only get here on a new detached note.
NewAmpEnv:

  // on a new detached note we must reinit the envelopes
  reinit NewAmpEnv

  // freezing of any controls for detached notes goes here, ie env values

  // freeze last amp value, new env starts from there.
  ampstrt:i = i(amp)

  // The actual amp env section, we get here on both reinit and continuing passes
  // However, the reinit pass *restarts* the envelope.
AmpEnv:

  // Amp envelope section, we must hit this on all passes

  // Envelope starts from the last value used, 0.001 if a note finished the release
  // Envelope just ends parked on the sus level.
  // Uncomment whichever version of the env you want to use

  // "String damping" version of the env
  // quickly goes to 0.001 before the attack
  ampenv = linseg:k(ampstrt, ampmute, 0.001, ampatt, 1, ampdec, ampsus, 1, ampsus)

  // "Continuous sound" version of the env
  // env starts from last value. long release time will change slope of attack
  // kampenv linseg iampstrt, iampatt, 1, iampdec, iampsus, 1, iampsus

  // End the reint pass for the NewAmpEnv
  // ( This has no effect during non reinit passes )
  rireturn

  // skip the release section
  kgoto DoneAmpControl

  // The Release Envelope section.

  // The release env starts from the last amp value used, and closes to 0.0001
  // Between notes ( after release time ) it is held at 0.0001 so we hear silence.

  // On the first kpass of a release we do the reinit section and the release env code.
  // On subsequent kpasses we hop ahead to the release env code.

ReleaseSection:

  if (g1_synstate == 5) kgoto NewRelease
  kgoto Releasing

NewRelease:

  reinit NewRelease

  // freeze the ampenv starting points here
  ampstrt = i(amp)

Releasing:

  // release env starts from last amp value used and parks on 0.0001
  amprelenv = expseg:k(ampstrt, amprel, 0.0001, 1, 0.0001)

  rireturn

  // ( label we hop to when skipping the release code )
DoneAmpControl:

  // Pitch and Velocity portamento section

  // We have finished the env code. Now we do the pitch ramp code
  // Note: we should be here on all passes, even release passes, as we might
  // play a very short note with a long port time, and have the pitch still
  // be gliding during the release stage.

  // On either new detached or new legato notes, we must reinit the frq ramps
  // We merely choose which port time to use based on detached or legato
  if (g1_synstate == 1 || g1_synstate == 3) kgoto NewFrq

  // on all other passes continue the pitch ramps
  kgoto FrqRamp

NewFrq:

  // start the reinit pass from NewFrq
  reinit NewFrq

  // freeze the starting pitch for the portamento
  // the start pitch is the last used pitch from the previous note
  // this is working
  frqstrt:i = i(frq)

  // choose which portamento speed to use
  synstate:i = i(g1_synstate)
  frqprt = (synstate == 1 ? detfrqprt : legfrqprt)

  // Freeze the destination pitch from the global pitch control
  // This line is different from the other versions
  frqdest:i = i(g1_frq)

  // we get here on all passes, including the reinit ones
FrqRamp:

  // the pitch ramp straightens out on the destination pitch
  frq = expseg:k(frqstrt, frqprt, frqdest, 1, frqdest)

  // end the NewFrq reinit pass
  rireturn

  // Sound Section

  // The envelopes and pitch ramps have been generated, now we make some noise.

  // Three detuned oscillators so we can hear beating
  sig1:a = oscil:a(0.33, frq, 1)
  sig2:a = oscil:a(0.33, frq * 0.995, 2)
  sig3:a = oscil:a(0.33, frq * 1.005, 3)

  // Combine the oscillators
  sigcomp:a = sig1 + sig2 + sig3

  // choose which envelope we should use based on gk1_synstate
  amp = (g1_synstate == 5 || g1_synstate == 6 ? amprelenv : ampenv)

  // amplify using linear interpolation of the envelope for smoothness
  sigout:a = sigcomp * a(amp) * volume

  // output the signal
  outs sigout, sigout

  // debugging stuff, uncomment this to watch the parser in action
  // printks "Active notes:  %5.0f  ", 0.2, gk1_active
  // printks "Synstate:  %5.0f \\n", 0.2, gk1_synstate

  // Update the synstate.

  g1_synstate = (g1_synstate == 1 ? 2 : g1_synstate)
  g1_synstate = (g1_synstate == 3 ? 4 : g1_synstate)
  g1_synstate = (g1_synstate == 5 ? 6 : g1_synstate)

  // That's it!

endin
</CsInstruments>
<CsScore>
// a simple additive synthesis waveform for this example

// turn on the instrument, for some reason ihold won't work with reinits
i 130 0 25

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
