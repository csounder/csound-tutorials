<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pendulum-waves-modern.csd: Pendulum Waves
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  gRefresh@global:k = metro(32)
endin

instr 2
  MToPix:i = 400                                       // scaling sizes to pixels
  x_OS:i = 150                                         // x position offset
  Rad:i = 7                                            // radius of bob (visual only)
  InitAngle:i = 75                                     // initial angle from which to swing
  InitAngle /= 90                                      // initial angle in radians
  Speed:i = 0.3                                        // speed modulation of the process: 1=normal <1=slowed down etc.
  Damp:i = 0.001                                       // amount of damping experience by the pendulums
  iL:i = ((60 / (2 * 3.1415927 * p4))^2) * 9.81        // calculate length of pendulum
  iT:i = 2 * 3.1415927 * sqrt(iL / 9.81) * (1 / Speed) // period of a pendulum swing - dependent upon pendulum length but not mass
  amp:k init InitAngle                                 // set initial angle
  amp = amp / (1 + (Damp / kr))                        // amplitude of swing, decreased by damping coefficient upon each k-cycle
  kphs:k = poscil:k(amp, 1 / iT, -1, 0.75)             // pendulum phase
  time:k init 0                                        // initialise elapsed time counter
  if metro:k(8) == 1 then                              // update elapsed time widget 8 times per second
  chnset time, "time"                                  // send new time value to numberbox widget
  endif
  time += Speed / kr                                   // increment time (account for speed modulation)
  Sident:S = sprintf("bob_ident%d", p5)
  if gRefresh == 1 then                                // if a (graphic) refresh trigger is received...
  x_pix:k = sin(3.1415927 * kphs * 0.5) * iL * MToPix  // use trig to calculate x position for bob
  y_pix:k = cos(3.1415927 * kphs * 0.5) * iL * MToPix  // use trig to calculate y position for bob
  Smsg:S = sprintfk("bounds(%d, %d, %d, %d)", x_pix + x_OS - (Rad * 0.5), y_pix - (Rad * 0.5), Rad, Rad) // generate message for new position of widget
  chnset Smsg, Sident                                  // send new position message to widget
  endif
  if trigger(kphs, 0, 2) == 1 && timeinstk() != 1 then // if pendulum is crossing the sound trigger line
  cps:i = cpsmidinn(20 + (p5 * 6.717))                 // derive a sound frequency value from the length of the pendulum
  event "i", 3, 0, 440 / cps, cps                      // trigger a sound event
  endif
SKIP:
endin

instr 3                                                // a simple sound 'ping'
  env:a = expon:a(1, p3, 0.001)
  amp:i = 1 / octcps(p4)
  sig:a = poscil:a(amp * env, p4)
  sig *= poscil:a(1, 300)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 36

i 2 0 36 49 1
i 2 0 36 50 2
i 2 0 36 51 3
i 2 0 36 52 4
i 2 0 36 53 5
i 2 0 36 54 6
i 2 0 36 55 7
i 2 0 36 56 8
i 2 0 36 57 9
i 2 0 36 58 10
i 2 0 36 59 11
i 2 0 36 60 12
</CsScore>
</CsoundSynthesizer>
