<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pendulum-waves-2-modern.csd: Pendulum Waves, All in One Instrument
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                                              // the end
  event_i "e", 0, 30
endin

instr 1                                                 // start pendulums
  gRefresh@global:k = metro(32)                         // refresh rate
  gkFreqs@global:k[] init 12                            // array of pendulum frequency values
  gRestart@global:k init 0                              // Restart
  gMToPix@global:k init 400                             // Mto pix, 10 to 5000
  gkFreqs[0] = 49
  gkFreqs[1] = 50
  gkFreqs[2] = 51
  gkFreqs[3] = 52
  gkFreqs[4] = 53
  gkFreqs[5] = 54
  gkFreqs[6] = 55
  gkFreqs[7] = 56
  gkFreqs[8] = 57
  gkFreqs[9] = 58
  gkFreqs[10] = 59
  gkFreqs[11] = 60
  gL12@global:k = ((60 / (2 * 3.1415927 * gkFreqs[11]))^2) * 9.81 // length of the last pendulum
  iCount:i = 0
loop:
  event_i "i", 2 + (iCount / 100), 0, 3600, iCount
  loop_lt iCount, 1, 12, loop
endin

instr 2                                                 // a pendulum
  if changed(gRestart) == 1 then                        // if a restart trigger has been received
  reinit RESTART                                        // reinitialise from label
  endif
RESTART:
  x_OS:i = 150                                          // x position offset
  Rad:i = 7                                             // radius of bob (visual only)
  InitAngle:i = -75                                     // Initial angle, -90 to 90
  InitAngle /= -90                                      // in radians
  Speed:k init 0.2                                      // Speed, -10 to 10
  kpause:k init 0                                       // Pause
  sync:k init 0                                         // Sync
  TrigAngle:k init 0                                    // Trig angle, -90 to 90
  Damping:k init 0                                      // Damping, 0 to 0.1
  if changed(TrigAngle) == 1 then                       // if sound trigger angle is changed...
  Smsg:S = sprintfk("rotate(%f, 1, 1)", -TrigAngle / 90 * 1.57) // create a new string for the Cabbage line widget
  chnset Smsg, "TrigAngleID"                            // send string to the widget to update its appearance
  endif
  Freq:k = gkFreqs[p4]                                  // read frequency value for this pendulum from array
  kL:k = ((60 / (2 * 3.1415927 * Freq))^2) * 9.81       // calculate length of pendulum
  if kpause == 1 kgoto SKIP                             // if pause button is on skip all further processes in this instrument
  if sync == 0 then                                     // is sync button is off (follow normal behaviour)
  Period:k = 2 * 3.1415927 * sqrt(kL / 9.81) * (1 / Speed) // period of a pendulum swing - dependent upon pendulum length but not mass
  else
  Period = 2 * 3.1415927 * sqrt(gL12 / 9.81) * (1 / Speed) // sync is on: all pendulums use the same length value
  endif
  amp:k init InitAngle                                  // amplitude initialised according to initial angle of swing set by widget
  amp = amp / (1 + (Damping / kr))                      // amplit; update elapsed time widget 8 times per secondude of swing, decreased by damping coefficient upon each k-cycle
  kphs:k = poscil:k(amp, 1 / Period, -1, 0.75)          // pendulum phase
  time:k init 0                                         // initialise elapsed time counter
  if metro:k(8) == 1 then
  chnset time, "time"                                   // send new time value to numberbox widget
  endif
  if sync == 0 then                                     // if sync is off, (i.e. in sync-on mode, freeze elapsed time counter)
  time += Speed / kr                                    // increment time (account for speed modulation)
  endif
  Sident:S = sprintf("bob_ident%d", p4 + 1)             // generate a string for the ident name for this particular pendulum bob
  if gRefresh == 1 then                                 // if a (graphic) refresh trigger is received...
  x_pix:k = sin(3.1415927 * kphs * 0.5) * kL * gMToPix  // use trig to calculate x position for bob
  y_pix:k = cos(3.1415927 * kphs * 0.5) * kL * gMToPix  // use trig to calculate y position for bob
  Smsg = sprintfk("bounds(%d, %d, %d, %d)", x_pix + x_OS - (Rad * 0.5), y_pix - (Rad * 0.5), Rad, Rad) // generate message for new position of widget
  chnset Smsg, Sident                                   // send new position message to widget
  endif
  if trigger(kphs, TrigAngle / 90, 2) == 1 && timeinstk() != 1 then // if pendulum is crossing the sound trigger line
  cps:i = cpsmidinn(20 + ((p4 + 1) * 6.717))            // derive a sound frequency value from the length of the pendulum
  event "i", 3, 0, 440 / cps, cps                       // trigger a sound event
  endif
SKIP:
endin

instr 3                                                 // a sound ping
  env:a = expon:a(1, p3, 0.001)
  amp:i = 1 / octcps(p4)
  sig:a = poscil:a(amp * env, p4)
  sig *= poscil:a(1, 300)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1    0 36
</CsScore>
</CsoundSynthesizer>
