<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-fof-choir-modern.csd: FOF Choir
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

seed 0

// Author: Iain McCurdy (2012)

gsine@global:i = ftgen(0, 0, 4096, 10, 1)                 // sine wave
gexp@global:i = ftgen(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5) // exponential curve used to define the envelope shape of FOF pulses
gsendL@global:a, gsendR@global:a init 0

// function tables storing data for various voice formants
// the first value of each table defines the number of data elements in the table
// THIS IS NEEDED BECAUSE TABLES SIZES MUST BE POWERS OF 2 TO FACILITATE INTERPOLATED TABLE READING (tablei)
// bass
gBF1@global:i = ftgen(0, 0, 8, -2, 4, 600, 400, 250, 350) // freq
gBF2@global:i = ftgen(0, 0, 8, -2, 4, 1040, 1620, 1750, 600) // freq
gBF3@global:i = ftgen(0, 0, 8, -2, 4, 2250, 2400, 2600, 2400) // freq
gBF4@global:i = ftgen(0, 0, 8, -2, 4, 2450, 2800, 3050, 2675) // freq
gBF5@global:i = ftgen(0, 0, 8, -2, 4, 2750, 3100, 3340, 2950) // freq

gBDb1@global:i = ftgen(0, 0, 8, -2, 4, 0, 0, 0, 0)        // dB
gBDb2@global:i = ftgen(0, 0, 8, -2, 4, -7, -12, -30, -20) // dB
gBDb3@global:i = ftgen(0, 0, 8, -2, 4, -9, -9, -16, -32)  // dB
gBDb4@global:i = ftgen(0, 0, 8, -2, 4, -9, -12, -22, -28) // dB
gBDb5@global:i = ftgen(0, 0, 8, -2, 4, -20, -18, -28, -36) // dB

gBBW1@global:i = ftgen(0, 0, 8, -2, 4, 60, 40, 60, 40)    // band width
gBBW2@global:i = ftgen(0, 0, 8, -2, 4, 70, 80, 90, 80)    // band width
gBBW3@global:i = ftgen(0, 0, 8, -2, 4, 110, 100, 100, 100) // band width
gBBW4@global:i = ftgen(0, 0, 8, -2, 4, 120, 120, 120, 120) // band width
gBBW5@global:i = ftgen(0, 0, 8, -2, 4, 130, 120, 120, 120) // band width
// tenor
gTF1@global:i = ftgen(0, 0, 8, -2, 5, 650, 400, 290, 400, 350) // freq
gTF2@global:i = ftgen(0, 0, 8, -2, 5, 1080, 1700, 1870, 800, 600) // freq
gTF3@global:i = ftgen(0, 0, 8, -2, 5, 2650, 2600, 2800, 2600, 2700) // freq
gTF4@global:i = ftgen(0, 0, 8, -2, 5, 2900, 3200, 3250, 2800, 2900) // freq
gTF5@global:i = ftgen(0, 0, 8, -2, 5, 3250, 3580, 3540, 3000, 3300) // freq

gTDb1@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gTDb2@global:i = ftgen(0, 0, 8, -2, 5, -6, -14, -15, -10, -20) // dB
gTDb3@global:i = ftgen(0, 0, 8, -2, 5, -7, -12, -18, -12, -17) // dB
gTDb4@global:i = ftgen(0, 0, 8, -2, 5, -8, -14, -20, -12, -14) // dB
gTDb5@global:i = ftgen(0, 0, 8, -2, 5, -22, -20, -30, -26, -26) // dB

gTBW1@global:i = ftgen(0, 0, 8, -2, 5, 80, 70, 40, 40, 40) // band width
gTBW2@global:i = ftgen(0, 0, 8, -2, 5, 90, 80, 90, 80, 60) // band width
gTBW3@global:i = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 100) // band width
gTBW4@global:i = ftgen(0, 0, 8, -2, 5, 130, 120, 120, 120, 120) // band width
gTBW5@global:i = ftgen(0, 0, 8, -2, 5, 140, 120, 120, 120, 120) // band width
// counter tenor
gCTF1@global:i = ftgen(0, 0, 8, -2, 5, 660, 440, 270, 430, 370) // freq
gCTF2@global:i = ftgen(0, 0, 8, -2, 5, 1120, 1800, 1850, 820, 630) // freq
gCTF3@global:i = ftgen(0, 0, 8, -2, 5, 2750, 2700, 2900, 2700, 2750) // freq
gCTF4@global:i = ftgen(0, 0, 8, -2, 5, 3000, 3000, 3350, 3000, 3000) // freq
gCTF5@global:i = ftgen(0, 0, 8, -2, 5, 3350, 3300, 3590, 3300, 3400) // freq

gTBDb1@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)    // dB
gTBDb2@global:i = ftgen(0, 0, 8, -2, 5, -6, -14, -24, -10, -20) // dB
gTBDb3@global:i = ftgen(0, 0, 8, -2, 5, -23, -18, -24, -26, -23) // dB
gTBDb4@global:i = ftgen(0, 0, 8, -2, 5, -24, -20, -36, -22, -30) // dB
gTBDb5@global:i = ftgen(0, 0, 8, -2, 5, -38, -20, -36, -34, -30) // dB

gTBW1 = ftgen(0, 0, 8, -2, 5, 80, 70, 40, 40, 40)         // band width
gTBW2 = ftgen(0, 0, 8, -2, 5, 90, 80, 90, 80, 60)         // band width
gTBW3 = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 100)    // band width
gTBW4 = ftgen(0, 0, 8, -2, 5, 130, 120, 120, 120, 120)    // band width
gTBW5 = ftgen(0, 0, 8, -2, 5, 140, 120, 120, 120, 120)    // band width
// alto
gAF1@global:i = ftgen(0, 0, 8, -2, 5, 800, 400, 350, 450, 325) // freq
gAF2@global:i = ftgen(0, 0, 8, -2, 5, 1150, 1600, 1700, 800, 700) // freq
gAF3@global:i = ftgen(0, 0, 8, -2, 5, 2800, 2700, 2700, 2830, 2530) // freq
gAF4@global:i = ftgen(0, 0, 8, -2, 5, 3500, 3300, 3700, 3500, 2500) // freq
gAF5@global:i = ftgen(0, 0, 8, -2, 5, 4950, 4950, 4950, 4950, 4950) // freq

gADb1@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gADb2@global:i = ftgen(0, 0, 8, -2, 5, -4, -24, -20, -9, -12) // dB
gADb3@global:i = ftgen(0, 0, 8, -2, 5, -20, -30, -30, -16, -30) // dB
gADb4@global:i = ftgen(0, 0, 8, -2, 5, -36, -35, -36, -28, -40) // dB
gADb5@global:i = ftgen(0, 0, 8, -2, 5, -60, -60, -60, -55, -64) // dB

gABW1@global:i = ftgen(0, 0, 8, -2, 5, 50, 60, 50, 70, 50) // band width
gABW2@global:i = ftgen(0, 0, 8, -2, 5, 60, 80, 100, 80, 60) // band width
gABW3@global:i = ftgen(0, 0, 8, -2, 5, 170, 120, 120, 100, 170) // band width
gABW4@global:i = ftgen(0, 0, 8, -2, 5, 180, 150, 150, 130, 180) // band width
gABW5@global:i = ftgen(0, 0, 8, -2, 5, 200, 200, 200, 135, 200) // band width
// soprano
gSF1@global:i = ftgen(0, 0, 8, -2, 5, 800, 350, 270, 450, 325) // freq
gSF2@global:i = ftgen(0, 0, 8, -2, 5, 1150, 2000, 2140, 800, 700) // freq
gSF3@global:i = ftgen(0, 0, 8, -2, 5, 2900, 2800, 2950, 2830, 2700) // freq
gSF4@global:i = ftgen(0, 0, 8, -2, 5, 3900, 3600, 3900, 3800, 3800) // freq
gSF5@global:i = ftgen(0, 0, 8, -2, 5, 4950, 4950, 4950, 4950, 4950) // freq

gSDb1@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gSDb2@global:i = ftgen(0, 0, 8, -2, 5, -6, -20, -12, -11, -16) // dB
gSDb3@global:i = ftgen(0, 0, 8, -2, 5, -32, -15, -26, -22, -35) // dB
gSDb4@global:i = ftgen(0, 0, 8, -2, 5, -20, -40, -26, -22, -40) // dB
gSDb5@global:i = ftgen(0, 0, 8, -2, 5, -50, -56, -44, -50, -60) // dB

gSBW1@global:i = ftgen(0, 0, 8, -2, 5, 80, 60, 60, 70, 50) // band width
gSBW2@global:i = ftgen(0, 0, 8, -2, 5, 90, 90, 90, 80, 60) // band width
gSBW3@global:i = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 170) // band width
gSBW4@global:i = ftgen(0, 0, 8, -2, 5, 130, 150, 120, 130, 180) // band width
gSBW5@global:i = ftgen(0, 0, 8, -2, 5, 140, 200, 120, 135, 200) // band width

gactive@global:k init 0                                   // Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

opcode fofx5(fund:k, vowel:k, oct:k, FormScale:k, BWScale:k, FAmp1:k, FAmp2:k, FAmp3:k, FAmp4:k, FAmp5:k, ivoice:i):a

  ivoice = limit:i(ivoice, 0, 4)                          // protect against out of range values for ivoice
  // create a macro for each formant to reduce code repetition

  // execute macro multiple times
  nvals:i = table:i(0, gBF1 + (ivoice * 15) + 1 - 1)
  nvals = nvals - 1
  k1form:k = tablei:k(1 + (vowel * nvals), gBF1 + (ivoice * 15) + 1 - 1)
  k1form *= FormScale
  k1db:k = tablei:k(1 + (vowel * nvals), gBDb1 + (ivoice * 15) + 1 - 1)
  k1amp:k = ampdb(k1db)
  k1band:k = tablei:k(1 + (vowel * nvals), gBBW1 + (ivoice * 15) + 1 - 1)
  k1band *= BWScale
  if changed:k(k1form, k1db, k1band) == 1 && active:i(p1) == 1 then
  Schan:S = sprintfk("f%d", k(1))
  chnset k1form, Schan
  Schan = sprintfk("dB%d", k(1))
  chnset k1db, Schan
  Schan = sprintfk("BW%d", k(1))
  chnset k1band, Schan
  endif
  nvals = table:i(0, gBF1 + (ivoice * 15) + 2 - 1)
  nvals = nvals - 1
  k2form:k = tablei:k(1 + (vowel * nvals), gBF1 + (ivoice * 15) + 2 - 1)
  k2form *= FormScale
  k2db:k = tablei:k(1 + (vowel * nvals), gBDb1 + (ivoice * 15) + 2 - 1)
  k2amp:k = ampdb(k2db)
  k2band:k = tablei:k(1 + (vowel * nvals), gBBW1 + (ivoice * 15) + 2 - 1)
  k2band *= BWScale
  if changed:k(k2form, k2db, k2band) == 1 && active:i(p1) == 1 then
  Schan = sprintfk("f%d", k(2))
  chnset k2form, Schan
  Schan = sprintfk("dB%d", k(2))
  chnset k2db, Schan
  Schan = sprintfk("BW%d", k(2))
  chnset k2band, Schan
  endif
  nvals = table:i(0, gBF1 + (ivoice * 15) + 3 - 1)
  nvals = nvals - 1
  k3form:k = tablei:k(1 + (vowel * nvals), gBF1 + (ivoice * 15) + 3 - 1)
  k3form *= FormScale
  k3db:k = tablei:k(1 + (vowel * nvals), gBDb1 + (ivoice * 15) + 3 - 1)
  k3amp:k = ampdb(k3db)
  k3band:k = tablei:k(1 + (vowel * nvals), gBBW1 + (ivoice * 15) + 3 - 1)
  k3band *= BWScale
  if changed:k(k3form, k3db, k3band) == 1 && active:i(p1) == 1 then
  Schan = sprintfk("f%d", k(3))
  chnset k3form, Schan
  Schan = sprintfk("dB%d", k(3))
  chnset k3db, Schan
  Schan = sprintfk("BW%d", k(3))
  chnset k3band, Schan
  endif
  nvals = table:i(0, gBF1 + (ivoice * 15) + 4 - 1)
  nvals = nvals - 1
  k4form:k = tablei:k(1 + (vowel * nvals), gBF1 + (ivoice * 15) + 4 - 1)
  k4form *= FormScale
  k4db:k = tablei:k(1 + (vowel * nvals), gBDb1 + (ivoice * 15) + 4 - 1)
  k4amp:k = ampdb(k4db)
  k4band:k = tablei:k(1 + (vowel * nvals), gBBW1 + (ivoice * 15) + 4 - 1)
  k4band *= BWScale
  if changed:k(k4form, k4db, k4band) == 1 && active:i(p1) == 1 then
  Schan = sprintfk("f%d", k(4))
  chnset k4form, Schan
  Schan = sprintfk("dB%d", k(4))
  chnset k4db, Schan
  Schan = sprintfk("BW%d", k(4))
  chnset k4band, Schan
  endif
  nvals = table:i(0, gBF1 + (ivoice * 15) + 5 - 1)
  nvals = nvals - 1
  k5form:k = tablei:k(1 + (vowel * nvals), gBF1 + (ivoice * 15) + 5 - 1)
  k5form *= FormScale
  k5db:k = tablei:k(1 + (vowel * nvals), gBDb1 + (ivoice * 15) + 5 - 1)
  k5amp:k = ampdb(k5db)
  k5band:k = tablei:k(1 + (vowel * nvals), gBBW1 + (ivoice * 15) + 5 - 1)
  k5band *= BWScale
  if changed:k(k5form, k5db, k5band) == 1 && active:i(p1) == 1 then
  Schan = sprintfk("f%d", k(5))
  chnset k5form, Schan
  Schan = sprintfk("dB%d", k(5))
  chnset k5db, Schan
  Schan = sprintfk("BW%d", k(5))
  chnset k5band, Schan
  endif
  ris:i = 0.003                                           // grain pulse rise time
  dur:i = 0.02                                            // grain pulse duration
  dec:i = 0.007                                           // grain pulse decay
  olaps:i = 14850                                         // maximum number of overlaps (overestimate)
  fna:i = gsine                                           // function table for audio contained within fof grains
  fnb:i = gexp                                            // function table that defines the attack and decay shapes of each fof grain
  totdur:i = 3600                                         // total maximum duration of a note (overestimate)
  // FOF
  RandRange:i = 0.1

  RndFact:k = rspline:k(-RandRange, RandRange, 1, 10)
  RndFact = semitone(RndFact)
  a1:a = fof(k1amp, fund * RndFact, k1form, oct, k1band, ris, dur, dec, olaps, fna, fnb, totdur)
  a2:a = fof(k2amp, fund * RndFact, k2form, oct, k2band, ris, dur, dec, olaps, fna, fnb, totdur)
  a3:a = fof(k3amp, fund * RndFact, k3form, oct, k3band, ris, dur, dec, olaps, fna, fnb, totdur)
  a4:a = fof(k4amp, fund * RndFact, k4form, oct, k4band, ris, dur, dec, olaps, fna, fnb, totdur)
  a5:a = fof(k5amp, fund * RndFact, k5form, oct, k5band, ris, dur, dec, olaps, fna, fnb, totdur)

  // out
  sig:a = (a1 * FAmp1 + a2 * FAmp2 + a3 * FAmp3 + a4 * FAmp4 + a5 * FAmp5) / 5 // mix the five fof streams and reduce amplitude five-fold

  xout sig                                                // send audio back to caller instrument
endop

opcode ChoVoice(ain:a, DtnDep:k, DtnRte:k, ifn:i, icount:i, nvoices:i):a
  // read in input args.
  ktime:k = randomi:k(0.01, 0.1 * DtnDep, DtnRte, 1)      // create delay time value (linearly interpolating random function will implement pitch/time modulations)
  ptime:k = linseg:k(0, 0.001, 1)                         // portamento time (ramps up quickly from zero to a held value)
  ktime = portk(ktime, ptime)                             // apply portamento smoothing to delay time changes (prevents angular pitch changes)
  atime:a = interp(ktime)                                 // create an interpolated a-rate version of delay time function (this will prevent qualtisation artifacts)
  tap:a = vdelay3(ain, (atime + 0.0015) * 1000, 2000)     // one chorus voice: a moving delay
  Del:i = random:i(ksmps / sr, 0.2)                       // random fixed delay time. By also apply a fixed delay time we prevent excessive amplitude at ote onsets when many chorus voices (N.Voices) are used
  tap = delay(tap, Del)                                   // apply fixed delay
  mix:a init 0                                            // initialise amix variable (needed incase N.Voices is 1 in which case recirsion would not be used)
  if icount < nvoices then                                // if stack of chorus voices is not yet completed...
  mix = ChoVoice(ain, DtnDep, DtnRte, ifn, icount + 1, nvoices) // .. call the UDO again. Increment count number.
  endif
  xout tap + mix                                          // send chorus voice created in this interation (and all subsequent voices) back to caller instrument
endop

instr 1                                                   // instrument that continuously scans widgets
  gmonopoly@global:k init 1                               // Polyphonic
  gDtnDep@global:k init 1                                 // Detune depth, 0 to 4
  gDtnRte@global:k init 0.2                               // Detune rate, 0.01 to 40
  gvibdep@global:k init 0.35                              // Vibrato depth, 0 to 2
  gmodrte@global:k init 5                                 // Modulator: Modulation rate, 0.1 to 20
  gtrmdep@global:k init 0.2                               // Tremolo depth, 0 to 1
  glevel@global:k init 0.6                                // Level, 0 to 5
  gvowel@global:k = 0                                     // Vowel, 0 to 1
  goct@global:k = 0                                       // Octave
  gLegTim@global:k init 0.025                             // Legato time, 0.005 to 0.3
  gRvbMix@global:k init 0.15                              // Reverb: Mix, 0 to 1
  gRvbSize@global:k init 0.82                             // Reverb: Size, 0.5 to 1
  porttime:k = linseg:k(0, 0.001, 0.1)                    // portamento time (ramps up quickly from zero to a held value)
  gvowel = portk(gvowel, porttime)                        // apply portamento smoothing
  goct = portk(goct, porttime)
  gFiltOnOff@global:k init 0                              // FiltOnOff
  gkcf@global:k = 0                                       // Filter: Cutoff frequency
  gkbw@global:k = 0                                       // Bandwidth
  gkcf = portk(cpsoct(gkcf), porttime)                    // apply portamento smoothing
  gkbw = portk(gkbw * gkcf, porttime)                     // apply portamento smoothing
  gFormScale@global:k init 1                              // Frequency scale, 0.25 to 4
  gBWScale@global:k init 1                                // Bandwidth scale, 0.5 to 8
  gFAmp1@global:k init 1                                  // F amplitude 1, 0 to 1
  gFAmp2@global:k init 1                                  // F amplitude 2, 0 to 1
  gFAmp3@global:k init 1                                  // F amplitude 3, 0 to 1
  gFAmp4@global:k init 1                                  // F amplitude 4, 0 to 1
  gFAmp5@global:k init 1                                  // F amplitude 5, 0 to 1
endin

instr 2                                                   // triggered via MIDI
  gNoteTrig@global:k init 1                               // at the beginning of a new note set note trigger flag to '1'
  cps:i = cpsmidinn(p4)                                   // read in midi note pitch in cycles per second
  gvel@global:i = veloc(0, 1)                             // read in midi note velocity
  gcps@global:k = cps                                     // update a global krate variable for note pitch

  if i(gmonopoly) == 0 then                               // if we are *not* in legato mode...
  num:i = p4                                              // read midi note number (0 - 127)
  event_i "i", p1 + 1 + (num * 0.001), 0, -1, cps         // call soud producing instr
  rel:k = release()                                       // release flag (1 when note is released, 0 otherwise)
  if rel == 1 then                                        // when note is released...
  turnoff2 p1 + 1 + (num * 0.001), 4, 1                   // turn off the called instrument
  endif                                                   // end of conditional
  else                                                    // otherwise... (i.e. legato mode)
  iactive:i = i(gactive)                                  // number of active notes of instr 3 (note in release are disregarded)
  if iactive == 0 then                                    // ...if no notes are active
  event_i "i", p1 + 1, 0, -1                              // ...start a new held note
  endif
  endif
endin

instr 3
  ivoice:i = 5                                            // Voice, 1 to 5: Bass | Tenor | Countertenor | Alto | Soprano
  moddel:i = 0.3                                          // Modulator: Modulation delay, 0 to 2
  modris:i = 2                                            // Modulator: Modulation rise, 0 to 4
  nvoices:i = 6                                           // Number of voices, 1 to 50

  porttime:k = linseg:k(0, 0.001, 1)                      // portamento time function rises quickly from zero to a held value
  porttime = porttime * gLegTim                           // scale portamento time function with value from GUI knob widget

  if i(gmonopoly) == 1 then                               // if we are in legato mode...
  krel:k = release()                                      // sense when note has been released
  gactive = 1 - krel                                      // if note is in release, gkactive=0, otherwise =1
  cps:k = portk(gcps, porttime)                           // apply portamento smooth to changes in note pitch (this will only have an effect in 'legato' mode)
  kactive:k = active:k(p1 - 1)                            // ...check number of active midi notes (previous instrument)
  if kactive == 0 then                                    // if no midi notes are active...
  turnoff                                                 // ... turn this instrument off
  endif
  else                                                    // otherwise... (polyphonic / non-legato mode)
  cps = p4                                                // pitch equal to the original note pitch
  endif

  if gNoteTrig == 1 && gmonopoly == 1 then                // if a new note is beginning and if we are in monophonic mode...
  reinit RESTART_ENVELOPE                                 // reinitialise the modulations build up
  endif
RESTART_ENVELOPE:
  // vibrato (pitch modulation)
  modenv:k = linseg:k(0, 0.001 + moddel, 0, 0.001 + modris, 1) // modulation depth envelope - modulation can be delayed by the first envelope segement and the rise time is defined by the duration of the second segment
  DepVar:k = randomi:k(0.5, 1, 4)                         // random variance of the depth of modulation
  modenv = portk(modenv * DepVar, porttime)               // smooth changes in modulation envelope to prevent discontinuities whnever the envelope is restarted
  rireturn

  RteVar:k = randi:k(0.1, 4)                              // random variation of the rate of modulation

  vib:k = lfo:k(gvibdep * modenv, gmodrte * octave(RteVar), 0) // vibrato function

  // tremolo (amplitude modulation)
  trem:k = lfo:k(modenv * (gtrmdep / 2), gmodrte * octave(RteVar), 0) // tremolo LFO function
  trem = (trem + 0.5) + (gtrmdep * 0.5)                   // offset and rescale tremolo function according to tremolo depth widget setting

  RelTim:i = 0.05
  CpsAtt:k = expsegr:k(0.6, rnd(0.004) + 0.001, 1, RelTim, 1 - rnd(0.05)) // a little jump in pitch at the beginning of a note will give the note a realistic attack sound. This will be most apparent when note velocity is high. And a little gliss at the end of notes.

  cpsRnd:k = gaussi:k(1, 0.01, 10)                        // create a function that will be used to apply naturalistic pitch instability
  cps = cps * (1 + cpsRnd)                                // apply pitch instability
  sig:a = fofx5(cps * semitone(vib) * CpsAtt, gvowel, goct, gFormScale, gBWScale, gFAmp1, gFAmp2, gFAmp3, gFAmp4, gFAmp5, ivoice - 1) // CALL fofx5 UDO
  if gFiltOnOff == 1 then
  sig = reson(sig, gkcf, gkbw, 1)                         // parametric EQ
  endif
  att:a = linseg:a(0, (0.3 * (1 - gvel) * (nvoices^0.8)) + 0.01, 1) // amplitude envelope - attack time is influenced by key velocity
  sig = sig * att * trem * (0.3 + gvel * 0.7) * glevel    // apply amplitude controls: envelope, tremolo, key velocity and level

  if nvoices > 1 then
  mixL:a = ChoVoice(sig, gDtnDep, gDtnRte, gsine, 1, nvoices) // call UDO
  mixR:a = ChoVoice(sig, gDtnDep, gDtnRte, gsine, 1, nvoices) // call UDO

  sigL:a = mixL / (nvoices^0.5)                           // scale mix of chorus voices according to the number of voices...
  sigR:a = mixR / (nvoices^0.5)                           // ...and the right channel
  else                                                    // otherwise... (N.Voices = 1)
  sigL = sig                                              // send mono signal to both channels
  sigR = sig
  endif
  arel:a = linsegr:a(1, RelTim, 0)                        // release envelope
  sigL = sigL * arel                                      // apply release envelope
  sigR = sigR * arel

  wet:k = limit:k(2 * gRvbMix, 0, 1)                      // wet (reverb) level control (reaches maximum a knob halfway point and hold that value for the remainder of its travel)
  gsendL = gsendL + sigL * wet                            // send some audio to the reverb instrument
  gsendR = gsendR + sigR * wet
  dry:k = limit:k(2 * (1 - gRvbMix), 0, 1)                // dry level (stays at maximum for the first half of the knob's travel then ramps down to zero for the remainder of its travel)
  outs (sigL * dry) * 13, (sigR * dry) * 13               // send audio to output
  gNoteTrig = 0                                           // reset new-note trigger (in case it was '1')
endin

instr Effects
  if gRvbMix > 0 then
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 12000     // create stereo reverb signal
  outs aL * 13, aR * 13                                   // send reverb signal to speakers
  clear gsendL, gsendR                                    // clear reverb send variables
  endif
endin

instr 999
  a1:a, a2:a monitor
  fout "fofvoice.wav", 4, a1, a2
endin
</CsInstruments>
<CsScore>
i 1         0 40  // read widgets
i "Effects" 0 40  // reverb
// i 999 0 3600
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
