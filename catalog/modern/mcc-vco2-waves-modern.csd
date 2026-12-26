<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vco2-waves-modern.csd: Every Wave of vco2
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)  // table that stores a single cycle of a sine wave
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 2.0, 128, 10000.0) // table for exp slider

// user defined waveform -1: trapezoid wave with default parameters
tmp:i = ftgen(1, 0, 16384, 7, 0, 2048, 1, 4096, 1, 4096, -1, 4096, -1, 2048, 0)
ift:i = vco2init(-1, 10000, 0, 0, 0, 1)

instr 10                                   // gui
  trig:k = metro(10)
  if (trig == 1) then
  // switches
  gKPhs@global:k init 0                    // Phase
  kmode:k init 1                           // Waveform, 0 to 7: Sawtooth | Square / PWM | Sawtooth / Triangle / Ramp | Pulse | 4 * x * (1 - x) (i.e. integrated sawtooth) | Square Wave (no PWM - faster) | Triangle (no ramp - faster) | User Defined Waveform
  // sliders
  gamp@global:k init 0.1                   // Amplitude, 0 to 1
  cps:k init 0.45927                       // Frequency hertz, 0 to 1
  gcps@global:k = tablei:k(cps, gExp1, 1)

  gnyx@global:k init 0.25                  // Number of harmonics, 0 to 0.5
  gkpw@global:k = 0.5                      // Pulse width, 0 to 1
  gphs@global:k init 0                     // Initial phase, 0 to 1
  gphsDep@global:k init 0                  // Phase modulation depth, 0 to 1
  gphsRte@global:k init 0.001              // Phase modulation rate, 0.001 to 50

  gmode@global:k = (kmode * 2) + gKPhs
  endif
endin

instr 11                                   // init

endin

instr 1                                    // MIDI input instrument
  icps:i = cpsmidinn(p4)                   // read cycles per second value from MIDI input
  amp:i = 1 * p5 / 127                     // read in a note velocity value from the MIDI input

  // pitch bend
  SemitoneBendRange:i = 2                  // pitch bend range in semitones
  imin:i = 0                               // equilibrium position
  imax:i = SemitoneBendRange / 12          // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                            // PITCH BEND VARIABLE (IN oct FORMAT)
  oct:i = octcps(icps)
  kcps:k = cpsoct(oct + bend)

  iporttime:i = 0.05                       // portamento time variable
  kporttime:k = linseg:k(0, 0.001, iporttime) // create a ramping up function to represent portamento time
  kpw:k = portk(gkpw, kporttime)           // apply portamento smoothing
  env:k = linsegr:k(0, 0.01, 1, 0.01, 0)   // anti-click envelope
  if gmode=2 then                          // if 'sawtooth/triangle/ramp' has been selected...
  gkpw = limit:k(gkpw, 0.01, 0.99)         // limit pulse width to be between 0.01 and 0.99
  endif                                    // end of conditional branch
  kSwitch:k = changed(gnyx, gmode)
  if kSwitch=1 then                        // if i-rate variable change trigger is '1'...
  reinit UPDATE                            // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  if i(gKPhs)=0 then
  kphs:k = gphs                            // initial phase slider used
  else
  kphs = poscil:k(gphsDep * 0.5, gphsRte, gsine) // phase modulation
  kphs = kphs + 0.5                        // phase depth
  endif
  sig:a = vco2(env * amp * gamp, kcps, i(gmode), kpw, kphs, i(gnyx)) // CREATE vco2 OSCILLATOR
  rireturn                                 // return from reinitialisation pass to performance time passes
  outs sig * 3.9, sig * 3.9                // send audio to outputs
endin

instr 2                                    // VCO2 instrument
  iporttime:i = 0.05                       // portamento time variable
  kporttime:k = linseg:k(0, 0.001, iporttime) // create a ramping up function to represent portamento time

  cps:k = portk(gcps, kporttime)           // SET FUNDEMENTAL TO GUI SLIDER gkcps and APPLY PORTAMENTO SMOOTHING
  kpw:k = portk(gkpw, kporttime)           // apply portamento smoothing
  env:k = linsegr:k(0, 0.01, 1, 0.01, 0)   // anti-click envelope
  if gmode=2 then                          // if 'sawtooth/triangle/ramp' has been selected...
  gkpw = limit:k(gkpw, 0.01, 0.99)         // limit pulse width to be between 0.01 and 0.99
  endif                                    // end of conditional branch
  kSwitch:k = changed(gnyx, gmode)
  if kSwitch=1 then                        // if i-rate variable change trigger is '1'...
  reinit UPDATE                            // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  if i(gKPhs)=0 then
  kphs:k = gphs                            // initial phase slider used
  else
  kphs = poscil:k(gphsDep * 0.5, gphsRte, gsine) // phase modulation
  kphs = kphs + 0.5                        // phase depth
  endif
  sig:a = vco2(env * gamp, cps, i(gmode), kpw, kphs, i(gnyx)) // CREATE vco2 OSCILLATOR
  rireturn                                 // return from reinitialisation pass to performance time passes
  outs sig * 3.9, sig * 3.9                // send audio to outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
i 11 0.0 0.01  // INIT
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 2 0 12
</CsScore>
</CsoundSynthesizer>
