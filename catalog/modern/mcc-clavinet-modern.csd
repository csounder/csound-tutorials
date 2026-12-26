<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-clavinet-modern.csd: Clavinet D6
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label        | width | height | x | y

// switches        on | off | type | width | height | x | y | opcode | ins | starttim | dur
gbrilliant@global:k init 1                // Brilliant
gtreble@global:k init 1                   // Treble

gmedium@global:k init 1                   // Medium
gsoft@global:k init 1                     // Soft

gC_D@global:k init 1                      // C/D

gA_B@global:k init 1                      // A/B

// value_display_boxes   width | height | x | y

scal:i = ftgen(0, 0, 1024, -16, 20, 1024, -8, 0)
// sliders      min | max | exp | type | disp | width | height | x | y
glevel@global:k init 0.5                  // Level, 0 to 1
// knobs       min    | max | exp|  type |  disp    | width | x  | y
gfco1@global:k init 2500                  // Band 1: Cutoff, 50 to 5000
ggain1@global:k init 3                    // Band 1: Gain, 0.5 to 30
gkQ1@global:k init 1.25                   // Band 1: Q, 0.5 to 30
gfco2@global:k init 1000                  // Band 2: Cutoff, 50 to 5000
ggain2@global:k init 2.3                  // Band 2: Gain, 0.5 to 30
gkQ2@global:k init 1                      // Band 2: Q, 0.5 to 30
gfco3@global:k init 500                   // Band 3: Cutoff, 50 to 5000
ggain3@global:k init 1.3                  // Band 3: Gain, 0.5 to 30
gkQ3@global:k init 1                      // Band 3: Q, 0.5 to 30
gfco4@global:k init 200                   // Band 4: Cutoff, 50 to 5000
ggain4@global:k init 1.4                  // Band 4: Gain, 0.5 to 30
gkQ4@global:k init 2                      // Band 4: Q, 0.5 to 30
gpickA@global:k init 0.25                 // Set A: Pick, 0 to 1
gModA@global:k init 0.03                  // Set A: Modulation, 0 to 0.5
gRateA@global:k init 0.2                  // Set A: Rate, 0.001 to 20
gEnvA@global:k init 0                     // Set A: Envelope, 0 to 0.5
gTimeA@global:k init 0.05                 // Set A: Time, 0 to 0.5
gpickB@global:k init 0.07                 // Set B: Pick, 0 to 1
gModB@global:k init 0.03                  // Set B: Modulation, 0 to 0.5
gRateB@global:k init 0.15                 // Set B: Rate, 0.001 to 20
gEnvB@global:k init 0                     // Set B: Envelope, 0 to 0.5
gTimeB@global:k init 0.05                 // Set B: Time, 0 to 0.5
gRelAmpl@global:k init 2                  // Amplitude, 0 to 20
gRelTone@global:k init 1000               // Tone, 100 to 8000
gRelDTime@global:k init 0.01              // D time, 0.001 to 1
gRelDamp@global:k init 0.95               // Damp, 0.1 to 0.99
gRelATime@global:k init 0.05              // A time, 0.01 to 2
gplk@global:k init 0.005                  // Pluck, 0 to 1
gSusDamp@global:k init 0                  // Damp 2, 0 to 1
gHPF@global:k init 0                      // Filter: Highpass, 0 to 16
gLPF@global:k init 72                     // Filter: Lowpass, 1 to 72
ginharm@global:k init 0                   // Inharmonicity, -0.99 to 0.99
// set_initial_values value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

// table used to map of note played to bridge relection
grefl@global:i = ftgen(0, 0, 128, -27, 0, 0.4, 36, 0.4, 72, 0.01, 127, 0.01)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gtri@global:i = ftgen(0, 0, 4096, 7, 0, 1024, 1, 2046, -1, 1024, 0)
opcode FreqShifter(ain:a, fshift:k, ifn:i):a
  // read in input arguments
  areal:a, aimag:a hilbert ain            // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS:a = (mod1 - mod2)
  xout aFS                                // send audio back to caller instrument
endop
instr 1
  brilliant:i = i(gbrilliant)             // filter switch
  treble:i = i(gtreble)                   // filter switch
  medium:i = i(gmedium)                   // filter switch
  soft:i = i(gsoft)                       // filter switch
  C_D:i = i(gC_D)                         // single/dual pickup selector
  A_B:i = i(gA_B)                         // neck/bridge pickup selector
  cps:i = cpsmidinn(p4)                   // cps read from midi
  num:i = p4                              // note number read from midi
  vel:i = 0 + p5 * (1 - (0)) / 127        // velocity read from midi
  // pluck position is an i-rate variable so a mechanism is created to re-initialise the instrument if it is changed in realtime
  trig:k = changed(gplk)                  // if GUI knob changes, generate a trigger
  if trig == 1 then                       // if triggered...
  reinit UPDATE                           // reinitialise...
  endif
UPDATE:                                   // ...from here (until the end of the instrument)
  plk:i = i(gplk)                         // cast k-rate pluck position to i-rate variable
  // string vibration damping / reflectivity
  irefl:i = table:i(num, grefl)           // read reflectivity for this note from function table (lower notes will experience more damping)
  RelDTime:i = i(gRelDTime)               // release damping time: time for damping state to be established
  RelDamp:i = i(gRelDamp)                 // amount of damping upon release
  krefl:k = linsegr:k(irefl, RelDTime, RelDamp) // upon note release vibrations are damped quickly and dramatically
  krefl = limit:k(krefl + gSusDamp, 0.001, 0.999) // limit possible values for reflection/damping to prevent out of range values
  amp:i = vel * 0.3
  kenv:k = expseg:k(1, 0.01, 0.001, 1, 0.001) // create an amplitude envelope for the noise burst
  xcite:a = pinkish(kenv - 0.001)         // create a pink noise signal
  xcite = tone(xcite, cps * 2)
  krelease:k = release()                  // sense release of note
  RelAmpl:i = i(gRelAmpl)                 // release pluck amplitude
  RelTone:i = i(gRelTone)                 // tone of the release pluck
  if krelease == 1 then                   // if key is released...
  xcite = mpulse(RelAmpl, 0)              // audio impulse is created as an implementation of the release pluck impulse
  xcite = butlp(xcite, RelTone)           // lowpass filter the impulse
  endif

  EnvA:i = i(gEnvA)                       // pickup position envelope modulation depth
  EnvB:i = i(gEnvB)
  TimeA:i = i(gTimeA)                     // pickup position envelope modulation time
  TimeB:i = i(gTimeB)
  env1:k = transeg:k(EnvA, TimeA, -4, 0)  // envelope applied to the pickup position (pickup A)
  env2:k = transeg:k(EnvB, TimeB, -4, 0)  // envelope applied to the pickup position (pickup B)
  mod1:k = oscili:k(gModA, gRateA, gtri)  // lfo used to modulate pickup position (pickup A)
  mod2:k = oscili:k(gModB, gRateB, gtri)  // lfo used to modulate pickup position (pickup B)
  pickA:k = limit:k(gpickA + mod1 + env1, 0, 1) // consolidate pickup position between fixed value, lfo and envelope. Also protect against out of range values. (pickup A)
  pickB:k = limit:k(gpickB + mod2 + env2, 0, 1) // consolidate pickup position between fixed value, lfo and envelope. Also protect against out of range values. (pickup B)
  inharm:i = i(ginharm)                   // inharmonicity of the tone. negative values compress the spectrum, positive values expand it. Compensation will be applied to the fundemental so that it will remain consistent.
  FShift:i = cps * inharm                 // amount of frequency shift (in CPS)
  a1:a = repluck(plk, amp, cps, pickA, krefl, xcite) // employ plucked string model (pickup A)
  a2:a = repluck(plk, amp, cps, pickB, krefl, xcite) // employ plucked string model (pickup B)
  if (inharm != 0) then                   // only apply frequency shifting if inharmonicity is anything other than zero
  a1 = FreqShifter(a1, FShift, gsine)     // call frequency shifting UDO
  a2 = FreqShifter(a2, FShift, gsine)
  endif
  if (C_D == 0 && A_B == 0) then          // CA - neck pickup only
  sig:a = a1
  elseif (C_D == 0 && A_B == 1) then      // CB - bridge pickup only
  sig = a2
  elseif (C_D == 1 && A_B == 0) then      // DA - both pickups in phase
  sig = a1 + a2
  elseif (C_D == 1 && A_B == 1) then      // DB - both pickups. Pickup B 180 degrees out of phase
  sig = a1 - a2
  endif
  // velocity to brightness
  icf:i = (vel * 6) + 8                   // cutoff frequency in 'oct' format
  sig = butlp(sig, cpsoct(icf))           // lowpass filter audio signal
  mix:a = a(0)                            // audio mix of filter outputs (reset to silence upon each iteration)
  if (brilliant == 1) then                // if 'brilliant' selected...
  filt:a = rbjeq(sig, gfco1, 1, gkQ1, 1, 4) // bandpass filter sound
  mix = mix + (filt * ggain1)             // add a scaled amount of filtered signal to filter mix signal
  endif
  if (treble == 1) then                   // if 'treble' selected...
  filt = rbjeq(sig, gfco2, 1, gkQ2, 1, 4) // bandpass filter sound
  mix = mix + (filt * ggain2)             // add a scaled amount of filtered signal to filter mix signal
  endif
  if (medium == 1) then                   // if 'medium' selected...
  filt = rbjeq(sig, gfco3, 1, gkQ3, 1, 4) // bandpass filter sound
  mix = mix + (filt * ggain3)             // add a scaled amount of filtered signal to filter mix signal
  endif
  if (soft == 1) then                     // if 'soft' selected...
  filt = rbjeq(sig, gfco4, 1, gkQ4, 1, 4) // bandpass filter sound
  mix = mix + (filt * ggain4)             // add a scaled amount of filtered signal to filter mix signal
  endif
  if ((brilliant + treble + medium + soft) == 0) then // if no filters selected...
  mix = sig                               // ...just send unfiltered audio to filter section output
  endif
  if gHPF > 0 then                        // if HPF control is greater than 1...
  kcf:k = limit:k(cps * gHPF, 20, sr / 2) // prevent out of range values which would cause the filter to 'blow up'
  mix = buthp(mix, kcf)                   // filter tone relative to note fundemental
  endif
  if gLPF < 72 then                       // if LPF control is greater than 1...
  kcf = limit:k(cps * gLPF, 20, sr / 2)   // prevent out of range values which would cause the filter to 'blow up'
  mix = butlp(mix, kcf)                   // filter tone relative to note fundemental
  endif
  // release envelope
  RelATime:i = i(gRelATime)               // amplitude release time
  aenv:a = linsegr:a(1, RelATime, 0)      // amplitude release envelope (senses key release before entering final/only segment)
  // output signal
  aout:a = mix * aenv * glevel            // apply release envelope and level control
  outs aout, aout                         // send audio to outputs
endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
