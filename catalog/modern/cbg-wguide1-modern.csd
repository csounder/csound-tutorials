<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-wguide1-modern.csd: One Waveguide as Filter and Instrument
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

// Author: Iain McCurdy (2012)

// fn_num | init_time | size | gen_routine | num_grades | repeat |  base_freq  | base_key_midi | tuning_ratios:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10-----|---11----|---12---|---13----|----14---|----15---|---16----|----17---|---18----|---19---|----20----|---21----|---22----|---23---|----24----|----25----|----26----|----27----|----28----|----29----|----30----|----31----|----32----|----33----|----34----|----35----|----36----|
gTTable1@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, 1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2) // standard
gTTable2@global:i = ftgen(0, 0, 64, -2, 24, 2, cpsmidinn(60), 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, 1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, 1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, 1.9430623, 2) // quarter tones
gTTable3@global:i = ftgen(0, 0, 64, -2, 12, 0.5, cpsmidinn(60), 60, 2, 1.8877471, 1.7817962, 1.6817917, 1.5874001, 1.4983063, 1.414213, 1.33483924, 1.2599207, 1.1892069, 1.1224619, 1.059463, 1) // standard reversed
gTTable4@global:i = ftgen(0, 0, 64, -2, 24, 0.5, cpsmidinn(60), 60, 2, 1.9430623, 1.8877471, 1.8340067, 1.7817962, 1.73107, 1.6817917, 1.6339145, 1.5874001, 1.54221, 1.4983063, 1.4556525, 1.414213, 1.3739531, 1.33483924, 1.2968391, 1.2599207, 1.2240532, 1.1892069, 1.1553525, 1.1224619, 1.0905076, 1.059463, 1.0293022, 1) // quarter tones reversed
gTTable5@global:i = ftgen(0, 0, 64, -2, 10, 2, cpsmidinn(60), 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, 1.5157165, 1.6245047, 1.7411011, 1.8660659, 2) // decatonic
gTTable6@global:i = ftgen(0, 0, 64, -2, 36, 2, cpsmidinn(60), 60, 1, 1.0194406, 1.0392591, 1.059463, 1.0800596, 1.1010566, 1.1224618, 1.1442831, 1.1665286, 1.1892067, 1.2123255, 1.2358939, 1.2599204, 1.284414, 1.3093838, 1.334839, 1.3607891, 1.3872436, 1.4142125, 1.4417056, 1.4697332, 1.4983057, 1.5274337, 1.5571279, 1.5873994, 1.6182594, 1.6497193, 1.6817909, 1.7144859, 1.7478165, 1.7817951, 1.8164343, 1.8517469, 1.8877459, 1.9244448, 1.9618572, 2) // third tones
gTTable7@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable8@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(61), 61, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable9@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(62), 62, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable10@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(63), 63, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable11@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(64), 64, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable12@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(65), 65, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable13@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(66), 66, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable14@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(67), 67, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable15@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(68), 68, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable16@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(69), 69, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable17@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(70), 70, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable18@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(71), 71, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation

instr 1
  porttime:k = linseg:k(0, 0.01, 0.03)                    // create a variable that will be used for portamento time
  ginput@global:k init 0                                  // Control: Keyboard input
  gLowCut@global:k init 0                                 // Control: Low cut
  gkfreq@global:k = 160                                   // Control: Frequency, 8.2 to 12542
  gnotnum@global:k init 51                                // Control: Note number, 0 to 127
  gBandpassMode@global:k init 1                           // Bandpass mode, 1 to 3: Bandpass Off | Single Bandpass | Multiple Bandpass
  gBalanceOnOff@global:k init 0                           // Balance
  gBandwidth@global:k = 0.2                               // Bandwidth, 0.001 to 100
  gBandwidth = portk(gBandwidth, porttime)
  gHarmRatio@global:k = 1                                 // Harmonic, 1 to 48
  gHarmRatio = port(gHarmRatio, 0.5)
  gCutoffMode@global:k init 1                             // Cutoff, 1 to 2: Fixed | Ratio

  gcutoff@global:k init 8000                              // Hertz, 20 to 20000
  gCutoffRatio@global:k init 8                            // Ratio, 1 to 40
  gfeedback@global:k init 0.8                             // Feedback, -1 to 1
  gmix@global:k = 1                                       // Waveguide: Mix, 0 to 1
  gmix = portk(gmix, porttime)
  glevel@global:k = 0.7                                   // Waveguide: Level, 0 to 5
  glevel = portk(glevel, porttime)
  gkfreq = portk(gkfreq, porttime)
  gafreq@global:a = interp(gkfreq)
  gStWidth@global:k init 0                                // Control: Width, -0.2 to 0.2
  gDetune@global:k init 0                                 // Detune
  gDetuneAmt@global:k init -10                            // Cents, -50 to 50

  if changed(ginput) == 1 || timeinstk() == 1 then
  chnset sprintfk("visible(%d)", 1 - ginput), "freqID"
  chnset sprintfk("visible(%d)", 1 - ginput), "notnumID"
  chnset sprintfk("visible(%d)", ginput), "MIDITuningID"
  // chnset    sprintfk("visible(%d)",gkinput),"keyboardID"
  endif

  schedkwhen trigger(ginput, 0.5, 0), 0, 0, 99, 0, 1, 210, 115
  schedkwhen trigger(ginput, 0.5, 1), 0, 0, 99, 0, 1, 120, 210

  trig1:k = changed(gkfreq)
  trig2:k = changed(gnotnum)
  if trig1 == 1 then                                      // dual frequency and note number controls
  oct:k = octcps(gkfreq)
  chnset (oct - 3) * 12, "notnum"
  elseif trig2 == 1 then
  chnset cpsmidinn(gnotnum), "freq"
  endif

  event_i "i", 2, 0, -1
  trig:k = trigger(ginput, 0.5, 2)
  if trig=1 then
  if ginput=0 then
  event "i", 2, 0, -1
  else
  turnoff2 2, 0, 0
  endif
  endif

  // source sound
  gsource@global:k init 1                                 // Control: Source, 1 to 6: Live | Gravel | Dust | Air | Click | Pluck
  if gsource == 1 then
  gsigL@global:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  gsigR@global:a = gsigL
  elseif gsource == 2 then
  gsigL = gausstrig:a(0.5, 100, 8, 0)
  gsigR = gausstrig:a(0.5, 100, 8, 0)
  elseif gsource == 3 then
  dens:k = random:k(475, 525)
  gsigL = dust2:a(0.5, dens)
  dens = random:k(525, 475)
  gsigR = dust2:a(0.5, dens)
  elseif gsource == 4 then
  gsigL = pinkish(0.2)
  gsigR = pinkish(0.2)
  endif
endin

instr 2
  // MIDI and gui interoperability
  MIDIflag:i = 0                                          // if MIDI activated = 1, non-MIDI = 0
  mididefault 1, MIDIflag                                 // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

  if MIDIflag == 1 then                                   // if this is a MIDI activated note...
  Tuning:i = 1                                            // Tuning, 1 to 18: 12-TET | 24-TET | 12-TET rev. | 24-TET rev. | 10-TET | 36-TET | Just C | Just C# | Just D | Just D# | Just E | Just F | Just F# | Just G | Just G# | Just A | Just A# | Just B
  cps:i = cpstuni(p4, gTTable1 + Tuning - 1)
  inum:i = p4
  vel:i = 0 + p5 * (1 - (0)) / 127
  p1 = p1 + (rnd(1000) * 0.0001)
  if ginput=0 then
  turnoff
  endif
  kfreq:k init cps
  afreq:a init cps
  else
  kfreq = gkfreq
  afreq = gafreq
  endif                                                   // end of this conditional branch

  if gsource == 5 then
  sigL:a = mpulse(vel * 5, 0, 0.001)
  sigR:a = sigL
  elseif gsource == 6 then
  kenv:k = expseg:k(1, 0.08, 0.001, 1, 0.001)
  sigL = dust2:a(20 * (kenv - 0.001), 100)
  icf:i = cps * (1 + (4 * vel))
  icf = limit:i(icf, 20, 4000)
  sigL = butlp(sigL, icf)
  sigR = sigL
  else
  aenv:a = linsegr:a(0, 0.05, 1, 0.05, 0)
  sigL = gsigL * aenv
  sigR = gsigR * aenv
  endif

  if changed(gCutoffMode) == 1 then
  if gCutoffMode == 1 then

  else

  endif
  endif

  if gCutoffMode == 2 then
  cutoff:k = limit:k(gCutoffRatio * kfreq, 20, sr / 2)
  else
  cutoff = gcutoff
  endif

  LDiff:k = semitone(-gStWidth)
  RDiff:k = semitone(gStWidth)

  resL:a = wguide1(sigL, afreq * LDiff, cutoff, gfeedback)
  resR:a = wguide1(sigR, afreq * RDiff, cutoff, gfeedback)
  if gDetune == 1 then
  resL += wguide1:a(sigL, afreq * LDiff * cent(gDetuneAmt), cutoff, gfeedback)
  resR += wguide1:a(sigR, afreq * RDiff * cent(gDetuneAmt), cutoff, gfeedback)
  endif

  resL = dcblock(resL)
  resR = dcblock(resR)

  // low cut
  if gLowCut == 1 then
  resL = buthp(resL, kfreq)
  resR = buthp(resR, kfreq)
  resL = buthp(resL, kfreq)
  resR = buthp(resR, kfreq)
  endif

  // bandpass filter
  if gBandpassMode == 2 then
  FiltL:a = butbp(resL, kfreq * gHarmRatio, kfreq * gBandwidth)
  FiltR:a = butbp(resR, kfreq * gHarmRatio, kfreq * gBandwidth)
  FiltL = butbp(FiltL, kfreq * gHarmRatio, kfreq * gBandwidth)
  FiltR = butbp(FiltR, kfreq * gHarmRatio, kfreq * gBandwidth)
  if gBalanceOnOff == 1 then
  resL = balance2(FiltL, resL, 2)
  resR = balance2(FiltR, resR, 2)
  else
  resL = FiltL
  resR = FiltR
  endif
  elseif gBandpassMode == 3 then
  kcf:k = k(afreq) * LDiff
  knum:k = limit:k(int(gHarmRatio), 1, int((sr / 5) / kcf))
  kbw:k = kcf * gBandwidth * 0.01
  sep:k = knum + 1
  sepmode:i = 1
  scl:k = gBalanceOnOff + 1
  if changed:k(knum, scl) == 1 then
  reinit RESTART_RESONY
  endif
RESTART_RESONY:
  resL = resony(resL, kcf, kbw, i(knum) + 1, sep, sepmode, i(scl))
  resR = resony(resR, kcf, kbw, i(knum) + 1, sep, sepmode, i(scl))
  rireturn
  endif

  mixL:a = ntrpol:a(gsigL * aenv, resL, gmix)
  mixR:a = ntrpol:a(gsigR * aenv, resR, gmix)

  kenv = linsegr:k(1, 15, 0)
  mixL = mixL * glevel * kenv
  mixR = mixR * glevel * kenv
  time:k = timeinsts()
  krms:k = rms(mixL, 3)
  if krms < 0.00001 && time > 0.2 && MIDIflag == 1 then
  turnoff2 p1, 4, 0
  endif

  outs mixL * 0.75, mixR * 0.75                           // WGUIDE1 outputs are sent out
endin

instr 99
  ky:k = line:k(p4, p3, p5)
  if metro(16) == 1 then
  chnset sprintfk("pos(0, %d)", ky), "keyboardID"
  endif
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 5.4 0.57 48 100
i 2 6   0.57 55 80
i 2 6.6 0.57 60 90
i 2 7.2 0.57 63 85
i 2 7.8 0.57 67 95
i 2 8.4 0.57 72 110
i 2 9   0.57 70 90
i 2 9.6 1.14 67 80
</CsScore>
</CsoundSynthesizer>
