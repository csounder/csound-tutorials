<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-rubbed-resonators-modern.csd: Rub It, Do Not Strike It
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

// function tables storing modal frequency ratios
// single
grtos1@global:i = ftgen(0, 0, 2, -2, 1, 1)

// dahina
grtos2@global:i = ftgen(0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02)

// banyan
grtos3@global:i = ftgen(0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63)

// xylophone
grtos4@global:i = ftgen(0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147)

// tibetan bowl (180mm)
grtos5@global:i = ftgen(0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)

// spinel sphere with diameter of 3.6675mm
grtos6@global:i = ftgen(0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, 2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043)

// pot lid
grtos7@global:i = ftgen(0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15)

// red cedar wood plate
grtos8@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.09, 2.56)

// tubular bell
grtos9@global:i = ftgen(0, 0, -10, -2, 272 / 437, 538 / 437, 874 / 437, 1281 / 437, 1755 / 437, 2264 / 437, 2813 / 437, 3389 / 437, 4822 / 437, 5255 / 437)

// redwood wood plate
grtos10@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.11, 2.57)

// douglas fir wood plate
grtos11@global:i = ftgen(0, 0, -4, -2, 1, 1.42, 2.11, 2.47)

// uniform wooden bar
grtos12@global:i = ftgen(0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12)

// uniform aluminum bar
grtos13@global:i = ftgen(0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680)

// vibraphone 1
grtos14@global:i = ftgen(0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642)

// vibraphone 2
grtos15@global:i = ftgen(0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440)

// Chladni plates
grtos16@global:i = ftgen(0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935)

// tibetan bowl (152 mm)
grtos17@global:i = ftgen(0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027)

// tibetan bowl (140 mm)
grtos18@global:i = ftgen(0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409)

// wine glass
grtos19@global:i = ftgen(0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38)

// small handbell
grtos20@global:i = ftgen(0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)

// albert clock bell belfast
// girtos21 ftgen 0,0,-22,-2,  2.043260,1.482916,1.000000,3.328848,4.761811,1.477056,0.612007,2.661295,1.002793,4.023776,0.254139,2.043916,4.032463,2.659438,4.775560,5.500494,3.331014,0.809697,2.391301, 0.254098,1.901476,2.366563    ;,0.614968,2.046543,1.814887,3.130744,2.484426,0.558874,0.801697,0.070870,3.617036,2.782656
grtos21@global:i = ftgen(0, 0, -22, -2, 0.254098, 0.254139, 0.612007, 0.809697, 1.000000, 1.002793, 1.477056, 1.482916, 1.901476, 2.043260, 2.043916, 3.331014, 2.366563, 2.391301, 2.659438, 2.661295, 3.328848, 4.023776, 4.032463, 4.761811, 4.775560, 5.500494)

// wood block
grtos22@global:i = ftgen(0, 0, 4, -2, 915 / 915, 1540 / 915, 1863 / 915, 3112 / 915)

// harmonic 10
grtos23@global:i = ftgen(0, 0, -10, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)

// harmonic 20
grtos24@global:i = ftgen(0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)

// harmonic 30
grtos25@global:i = ftgen(0, 0, -30, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30)

// harmonic odd 10
grtos26@global:i = ftgen(0, 0, -10, -2, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19)

// harmonic odd 20
grtos27@global:i = ftgen(0, 0, -20, -2, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39)

seed 0                                     // random number generators seeded from the system clock
gsend@global:a init 0                      // initialise the global audio send variable
gsine@global:i = ftgen(0, 0, 4096, 10, 1)  // a sine wave
gdetuning@global:i = ftgen(0, 0, 128, 21, 6, 1) // random array used for fixing unique detune values for each note
ghanning@global:i = ftgen(0, 0, 4097, 20, 2)
// table that stores indicators for each active note. 1=active 0=inactive index_location=note_number
gNoteActive@global:i = ftgen(0, 0, 128, 2, 0)

gbright@global:k init 0
gsend init 0
gactive@global:k init 0                    // total number of active notes
gPolyLimit@global:k init 5

// udos
opcode scale_i(val:i, imax:i, imin:i):i
  val = (val * (imax - imin)) + imin
  xout val
endop

opcode SineVoice(freq:k, Movement:k, jitdep:k, jitrte:k, icount:i, nvoices:i, rtos:i, sfn:i):a
  mix:a = a(0)                             // initialise audio mix variable (mixture of all sine wave oscillators)
  if Movement == 1 then
  jit:k = gaussi:k(jitdep, 1, jitrte)      // jitter function (semitone deviation)
  else
  jit = oscil:k(jitdep, jitrte * randomi:k(0.8, 1.2, 1, 1), -1, rnd(1))
  endif
  rto:i = table:i(icount - 1, rtos)        // read the frequency ratio for this oscillator from the appropriate ratios table
  a1:a = poscil:a(1, a(semitone(jit) * freq * rto), sfn) // create the oscillator
  if icount < nvoices then                 // if not all required oscillators have been created yet...
  mix = SineVoice(freq, Movement, jitdep, jitrte, icount + 1, nvoices, rtos, sfn) // call the udo again, with the incremented counter
  endif
  xout mix + a1                            // send mix of all oscillators back the the udo output
endop

opcode ModeVoice(ain:a, freq:k, kq:k, damp:k, icount:i, nmodes:i, rtos:i):a // mode udo (k-rate base frequency) - used for non-midi mode
  // name input variables
  mix:a = a(0)                             // initialise audio mix variable (mixture of all mode filters)
  sig:a = a(0)                             // initialise audio for the mode filter in this iteration of the UDO. Only needed if only 1 mode is present.
  rto:i = table:i(icount - 1, rtos)        // read frequency ratio for current mode according to iteration counter
  ThisFreq:k = freq * rto                  // derive modal frequency from product of ratio and base frequency

  // legato smearing

  if sr / ThisFreq >= 3.1415927 then
  sig = mode(ain, a(ThisFreq), kq)         // create mode signal
  if damp > 0 then
  kamp:k = ((nmodes - icount + 1)^(-damp)) * (damp + 1)
  else
  kamp = icount^damp
  endif
  aamp:a = interp(kamp)
  sig = sig * aamp
  if icount < nmodes then                  // if all the modes in this current instrument have not yet been created...
  mix = ModeVoice(ain, freq, kq, damp, icount + 1, nmodes, rtos) // ...call modemodule udo again with incremented counter
  endif                                    // end of conditional branching
  endif
  xout mix + sig                           // send all audio back to caller instrument
endop                                      // end of udo

opcode sspline, k, Kiii
  dur:k, istart:i, end:i, curve:i xin      // read in input arguments
  mid:i = istart + ((end - istart) / 2)    // spline mid point value
  isspline:i = ftgentmp(0, 0, 4096, -16, istart, 4096 * 0.5, curve, mid, (4096 / 2) - 1, -curve, end) // generate 's' spline
  spd:k = i(dur) / dur                     // pointer speed as a ratio (with reference to the original duration)
  ptr:k init 0                             // pointer initial value
  kout:k = tablei:k(ptr, isspline)         // read value from table
  ptr = limit:k(ptr + ((ftlen(isspline) / (i(dur) * kr)) * spd), 0, ftlen(isspline) - 1) // increment the pointer by the required number of table points in one control cycle and limit it between first and last table point - final value will be held if pointer attempts to exceed table duration
  xout kout                                // send value back to caller instrument
endop

instr 1                                    // read in widgets (always on)
  gInput@global:k init 1                   // Excitation: Input, 1 to 3: Rubbing | Strike | Live
  gMovement@global:k init 1                // Excitation: Movement, 1 to 2: Random | Circular
  gkQ@global:k init 2000                   // Resonators: Q, 1 to 10000
  ImpDB:k init 0                           // Excitation: Amplitude, -70 to 0
  gHPF@global:k init 20                    // Excitation: Highpass, 20 to 20000
  gLPF@global:k init 20000                 // Excitation: Lowpass, 20 to 20000
  gJitDep@global:k init 0.4                // Excitation: Jit depth, 0 to 5
  gJitRte@global:k init 3                  // Excitation: Jit rate, 0.01 to 100
  gbright = 0                              // Resonators: Brightness, -4 to 4
  gdetune@global:k = 0                     // Tuning: Detune, 0 to 5
  gdetune = portk(gdetune, 0.1)
  gshift@global:k = 0                      // Tuning: Shift, 0 to 127
  gshift = portk(gshift, 0.1)
  gcompress@global:k = 0                   // Tuning: Compress, 0 to 1
  gcompress = portk(gcompress, 0.1)
  gmonopoly@global:k init 0                // Polyphony: Polyphonic
  gGlissTime@global:k init 0.1             // Polyphony: Glide time, 0.005 to 5
  gsound@global:k init 4                   // Resonators: Instrument, 1 to 27: Single | Dahina | Banyan | Xylophone | Tibetan Bowl 180mm | Spinel Sphere | Pot Lid | Red Cedar Wood Plate | Tubular Bell | Redwood Wood Plate | Douglas Fir Wood Plate | Uniform Wooden Bar | Uniform Aluminium Bar | Vibraphone 1 | Vibraphone 2 | Chladni Plates | Tibetan Bowl 152mm | Tibetan Bowl 140mm | Wine Glass | Small Handbell | Albert Clock Bell | Wood Block | Harmonic 10 | Harmonic 20 | Harmonic 30 | Harmonic Odd 10 | Harmonic Odd 20
  gChoMix@global:k init 0.5                // Chorus: Mix, 0 to 1
  gChoRte@global:k init 0.96               // Chorus: Rate, 0 to 20
  gChoDep@global:k init 0.01               // Chorus: Depth, 0 to 0.1
  gOutLev@global:k = 0.25                  // Output level, 0 to 1
  gOutLev = port(gOutLev, 0.05)
  gImpAmp@global:k = ampdbfs(ImpDB)        // convert from dB value to amp value
  gbright = port(gbright, 0.02)            // smooth changes using portamento
  trig:k = changed(gsound)                 // if sound combobox changes...
  if trig == 1 then
  event "i", 5, 0, 0.001                   // ...call instrument 5 to update 'N.Partials' number box
  endif
endin

instr 2                                    // MIDI triggered instrument
  gNoteTrig@global:k init 1                // at the beginning of a new note set note trigger flag to '1'
  num:i = p4
  gnum@global:k = num
  vel:i = 1 * p5 / 127                     // read in midi note velocity as a value within the range 0 to 1
  gvel@global:k init vel
  num = p4                                 // read in midi note number as an integer (used for create a table of active notes flags)
  krelease:k = release()                   // note release flag (0 = note held, 1 = note released)
  tablew 1 - krelease, num, gNoteActive    // write note release flag to table at the location corresponding to note number
  iactive:i = active:i(p1 + 1)

  if iactive == 0 || i(gmonopoly) == 0 then // if polyphonic mode or if this is the first in a series of notes in monophonic mode...
  event_i "i", p1 + 1, 0, 3600, num        // call instrument 3 with the appropriate p-fields
  endif
endin

instr 3                                    // impulse and modal resonators instrument
  inum:i = p4                              // note number

  // polyphony control
  PolyLimit:i = 5                          // Polyphony: Limit, 0 to 20
  if PolyLimit > 0 then
  gactive init i(gactive) + 1              // increment note counter
  if gactive > PolyLimit then              // if polyphony is exceeded (through the addition of new note)
  turnoff                                  // remove this note
  endif
  rel:k = release()                        // if note held = 0, if note released = 1
  trig:k = trigger(rel, 0.5, 0)            // when release flag crosses 0.5 upwards, i.e. note has been released...
  if trig == 1 then
  gactive = gactive - 1                    // ...decrement active notes counter
  endif
  endif

  trig = changed(gsound)
  if trig == 1 then
  reinit RESTART_INSTRUMENT
  endif
RESTART_INSTRUMENT:
  sound:i = i(gsound)

  if gmonopoly == 1 then
  // monophonic
  NoteTrig:k = changed(gnum)               // ...generate a trigger is a new note number is generated (from instr. 1)
  gNoteTrig = 0
  gOldNum@global:k init p4                 // old note number = first note number upon initial note being played
  if NoteTrig == 1 then                    // if a new (legato) note has been pressed
  reinit S_CURVE                           // begin a reinitialisation pass from label
  endif                                    // end of conditional branch
S_CURVE:                                   // a label. reinitialisation begins from here.
  knum:k = sspline(gGlissTime, i(gOldNum), i(gnum), 1) // CALL sspline UDO (FIXED PORTAMENTO TIME)
  rireturn                                 // return from initialisation pass
  gOldNum = knum                           // set old number current number
  // kporttime linseg 0,0.001,1
  // knum portk gknum,kporttime*gkGlissTime
  kactive:k = active:k(p1 - 1)
  kactive = limit:k(kactive, 0, 1)
  else
  // polyphonic
  knum = p4                                // base note number read from p4
  kactive = table:k(inum, gNoteActive)     // check whether the midi key corresponding to this note is being held or has been released (1 = held, 0 = released). this value will be used to control whether the impulse scound should be active or not.
  endif

  // detuning
  idtn:i = table:i(inum, gdetuning)
  kdtn:k = idtn * gdetune

  num2:k = (knum * (1 - gcompress)) + gshift // shifted and compressed version of knum

  icount:i = 1                             // counter to count iterations for recursive udos for sine oscillators and mode filters (starts at zero)
  rtos:i = grtos1 + sound - 1              // derive actual function table number for ratios according to 'sound' chosen
  nvoices:i = ftlen(rtos)                  // derive the number of voices needed for the 'sound' chosen
  activePort:k = port(kactive, 0.05)       // smooth note active on/off switching
  trig = changed(gNoteTrig)                // if a new note is started...
  if trig == 1 then
  reinit RESTART_ENVELOPE                  // ...reinitialise from the given label
  endif
RESTART_ENVELOPE:                          // if a new note is trigger reinitialisation from here occurs to start a new impulse buid-up envelope based on new velocity value
  vel:i = i(gvel)
  env:k = linseg:k(0, (1 - vel) + 0.01, vel) // create an amplitude envelope for the impulse sound. impulse sound will be velocity sensitive and the attack time of this envelope will be proportionate to the note velocity also.
  rireturn

  trig = changed(gsound)                   // to fix bug where sound would not update in mono mode
  if trig == 1 then
  reinit RESTART_INSTRUMENT2
  endif
RESTART_INSTRUMENT2:

  if gInput == 1 then
  SineMix:a = SineVoice(cpsmidinn(num2) * semitone(kdtn), gMovement, gJitDep, gJitRte, icount, nvoices, rtos, gsine) // call sine oscillator udo (it will be recursively recalled within the udo the appropriate number of times according to invoices)
  SineMix = SineMix * 0.002 * activePort * env * gImpAmp // scale the mixture of sines audio signal
  SineMix = buthp(SineMix, gHPF)
  Input:a = butlp(SineMix, gLPF)
  elseif gInput == 2 then                  // strike impulse
  tim:i = scale_i(vel^0.125, 0.001, 0.03)
  Input = tablei:a(line:a(0, tim, 1), ghanning, 1)
  Input *= vel
  Input = buthp(Input, gHPF)
  Input = butlp(Input, gLPF)
  else
  a1:a = diskin2:a("fox.wav", 1, 0, 1)     // the live input
  a2:a = a1
  Input = (a1 + a2) * activePort * gImpAmp
  Input = buthp(Input, gHPF)
  Input = butlp(Input, gLPF)
  endif
  modes:a = ModeVoice(Input, cpsmidinn(num2) * semitone(kdtn), gkQ, gbright, icount, nvoices, rtos) // call sine oscillator udo (it will be recursively recalled within the udo the appropriate number of times according to invoices)
  modes = (modes * 0.2 * gOutLev) / nvoices // scale the amplitude of the sound according to the number of modes in the chosen algorithm

  // polyphony limit envelope
  if PolyLimit > 0 then
  RelTim:i = 0.2                           // Polyphony: Release time, 0.01 to 5
  RelEnv:a = linsegr:a(1, RelTim, 0)
  modes = modes * RelEnv
  endif

  // track output amplitude. remove silent notes
  krms:k = rms(modes)                      // track the amplitude of the sound as an rms value
  threshold:i = 0.00001
  if krms < threshold && kactive=0 then    // if sound has died away and key is inactive...
  turnoff                                  // turn instrument off
  endif
  // xtratim 0.1      ;this is needed to prevent initialisation crashes, I'm not sure why

  outs modes * 4.9, modes * 4.9            // send mode filters output mixture to output and rescale according to the number of modes used
  gsend = gsend + modes * gChoMix
  gNoteTrig = 0                            // reset new-note trigger (in case it was '1')
endin

instr 4                                    // Chorus effect
  if gChoMix == 0 goto SKIP_CHORUS
  porttime:k = linseg:k(0, 0.001, 1)
  porttime = porttime / gChoRte
  kdlt1:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt1 = portk(kdlt1, porttime)
  adlt1:a = interp(kdlt1)
  cho1:a = vdelay(gsend, adlt1 * 1000, 1 * 1000)

  kdlt2:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt2 = portk(kdlt2, porttime)
  adlt2:a = interp(kdlt2)
  cho2:a = vdelay(gsend, adlt2 * 1000, 1 * 1000)

  pan1:k = randomi:k(0, 1, gChoRte, 1)
  kpan2:k = randomi:k(0, 1, gChoRte, 1)
  a1L:a, a1R:a pan2 cho1, pan1
  a2L:a, a2R:a pan2 cho2, kpan2
  choL:a = a1L + a2L
  choR:a = a1R + a2R
  outs choL * 4.9, choR * 4.9
  clear gsend
SKIP_CHORUS:
endin

instr 5                                    // update 'Number of Partials' number box
  invoices:i = ftlen(grtos1 + i(gsound) - 1) // derive the number of voices needed for the 'sound' chosen
  knvoices:k init invoices                 // create krate version of invoices
  chnset knvoices, "npartials"             // send value to number box
endin
</CsInstruments>
<CsScore>
i 1 0 36
i 4 0 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
