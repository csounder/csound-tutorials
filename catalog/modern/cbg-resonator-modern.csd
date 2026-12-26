<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-resonator-modern.csd: Bank of Tuned Resonators
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// Author: Iain McCurdy (2012,2021)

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

// A UDO IS CREATED WHICH ENCAPSULATES THE MODIFICATIONS TO THE resony OPCODE DISCUSSED IN THIS EXAMPLE
opcode resony2(ain:a, kbf:k, kbw:k, num:i, sep:k, sepmode:i, scl:i):a

  // IF 'Octaves (Total)' MODE SELECTED...
  if sepmode == 0 then
  reScale:i = divz:i(num, num - 1, 1)                     // prevent error if number of filters = zero
  sep = sep * reScale                                     // rescale separation

  // IF 'Hertz' MODE SELECTED...
  elseif sepmode == 1 then
  num = num + 1                                           // amend quirk whereby number resonances produced in this mode would actually be 1 fewer than the value demanded
  sep = num                                               // ksep IS NOT ESSESNTIAL IN THIS MODE, IT MERELY DOUBLES AS A BASE FREQUENCY CONTROL. THEREFORE SETTING IT TO NUMBER OF BANDS ENSURES THAT BASE FREQUENCY WILL ALWAYS BE DEFINED ACCURATELY BY kbf VALUE

  // IF 'Octaves (Adjacent)' MODE SELECTED...
  elseif sepmode == 2 then
  reScale = divz:i(num, num - 1, 1)                       // prevent error if number of filters = zero
  sep = sep * reScale                                     // rescale separation
  sep = sep * (num - 1)                                   // rescale separation interval according to the number of filters chosen
  sepmode = 0                                             // ESSENTIALLY WE ARE STILL USING MODE:0, JUST WITH THE ksep RESCALING OF THE PREVIOUS LINE ADDED

  endif

  aout:a = resony(ain, kbf, kbw, num, sep, sepmode, scl)
  xout aout
endop

opcode ButhpIt, a, akip
  aIn:a, kCF:k, Num:i, Cnt:i xin
  aOut:a = a(0)
  aOut = buthp(aIn, kCF)
  if Cnt < Num then
  aOut = ButhpIt(aOut, kCF, Num, Cnt + 1)
  endif
  xout aOut
endop

opcode ButlpIt, a, akip
  aIn:a, kCF:k, Num:i, Cnt:i xin
  aOut:a = a(0)
  aOut = butlp(aIn, kCF)
  if Cnt < Num then
  aOut = ButlpIt(aOut, kCF, Num, Cnt + 1)
  endif
  xout aOut
endop

opcode ButbpIt, a, akkip
  aIn:a, kCF:k, kBW:k, Num:i, Cnt:i xin
  aOut:a = a(0)
  aOut = butbp(aIn, kCF, kBW)
  if Cnt < Num then
  aOut = ButbpIt(aOut, kCF, kBW, Num, Cnt + 1)
  endif
  xout aOut
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.05)         // create a variable function that rapidly ramps up to a set value
  basemode:k init 1                                       // Base mode, 1 to 2: Dial | MIDI
  gDetune@global:k init 0                                 // Detune
  gDetuneAmt@global:k init -10                            // Cents, -50 to 50
  gHPFres@global:k init 0                                 // Highpass: Resonance, 0 to 1
  gLPFres@global:k init 0                                 // Lowpass: Resonance, 0 to 1
  gBPFmode@global:k init 1                                // Bandpass: Bandpass, 1 to 6: Off | 12 dB/oct | 24 dB/oct | 36 dB/oct | 48 dB/oct | 60 dB/oct
  gBPF_Ratio@global:k = 1.5                               // Bandpass: Ratio, 0.1 to 32
  gBPF_Ratio = portk(gBPF_Ratio, porttime)
  gBPFBW@global:k init 0.1                                // Bandpass: B width, 0.01 to 2

  if changed:k(basemode) == 1 then
  if basemode == 1 then
  event "i", 2, 0, -1

  else
  event "i", -2, 0, -1

  endif
  endif

endin

instr 2
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.05)         // create a variable function that rapidly ramps up to a set value
loop:
  kbf:k = 909                                             // Bf, 20 to 20000
  kbf *= cent((p1 - 2) * 15)
  gkbw@global:k = 13                                      // B width, 0.005 to 500
  ggain@global:k = 1                                      // Level, 0 to 2
  ggain = portk(ggain, porttime)
  gnum@global:k init 10                                   // Number, 1 to 80
  gsep@global:k init 2                                    // Separation octave, -11 to 11

  gsepmode@global:k = 1                                   // Separation mode, 1 to 3: octs.total | hertz | octs.adjacent
  gsepmode = gsepmode - 1

  gscl@global:k = 2                                       // Scaling mode, 1 to 3: none | peak response | RMS
  gscl = gscl - 1

  ginput@global:k init 1                                  // Input, 1 to 2: Live | Noise
  gHPFmode@global:k init 1                                // Highpass: Highpass, 1 to 7: Off | 12dB/oct | 24dB/oct | 36dB/oct | 48dB/oct | 60dB/oct | Resonant
  HPF_Ratio:k = 0.1                                       // Highpass: Ratio, 0.1 to 16
  gLPFmode@global:k init 1                                // Lowpass: Lowpass, 1 to 7: Off | 12dB/oct | 24dB/oct | 36dB/oct | 48dB/oct | 60dB/oct | Resonant
  LPF_Ratio:k = 32                                        // Lowpass: Ratio, 0.1 to 32
  kbf = portk(kbf, porttime)                              // smooth movement of slider variables
  sep:k = portk(gsep, porttime)
  LPF_Ratio = portk(LPF_Ratio, porttime)
  HPF_Ratio = portk(HPF_Ratio, porttime)

  // indicators
  if changed:k(gnum) == 1 then
  cnt:k = 1
  while cnt <= 80 do

  SID:S = sprintfk("Indic_ident%d", cnt)

  cnt += 1
  od
  endif

  if metro:k(20) == 1 then
  if changed:k(int(kbf), gsep, gnum, gsepmode) == 1 then
  cnt = 1
  while cnt <= gnum do
  if gsepmode == 0 then
  Intvl:k = kbf * (octave((cnt - 1) * (gsep / gnum)))

  elseif gsepmode == 1 then
  Intvl = kbf + (kbf * (cnt - 1))

  else
  Intvl = kbf * (octave((cnt - 1) * gsep))

  endif
  SID = sprintfk("Indic_ident%d", cnt)

  cnt += 1
  od
  endif
  endif

  // MIDI and gui interoperability
  MIDIflag:i = 0                                          // if MIDI activated = 1, non-MIDI = 0
  mididefault 1, MIDIflag                                 // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

  if MIDIflag == 1 then                                   // if this is a MIDI activated note...
  Tuning:i = 1                                            // Tuning, 1 to 18: 12-TET | 24-TET | 12-TET rev. | 24-TET rev. | 10-TET | 36-TET | Just C | Just C# | Just D | Just D# | Just E | Just F | Just F# | Just G | Just G# | Just A | Just A# | Just B
  cps:i = cpstuni(p4, gTTable1 + Tuning - 1)
  Bend:k init 0
  Bend = portk(Bend, porttime * 5)
  kbf = cps * semitone(Bend)
  Mod:k = 1                                               // controller 1, 1 to 0
  Mod = expcurve(Mod, 16)
  Mod = portk(Mod, porttime * 5)
  gkbw = 0.005 + (gkbw * Mod)
  Attack:i = 2                                            // Attack, 0.01 to 12
  iRelease:i = 5                                          // Release, 0.01 to 12
  Att:a = cosseg:a(0, Attack, 1)
  Rel:a = transegr:a(1, iRelease, -8, 0)
  Env:a = Att * Rel
  else
  Env = 1
  endif                                                   // end of this conditional branch

  if ginput == 1 then
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)                  // the live input
  sigR:a = sigL
  else
  sigL = pinker()
  sigR = pinker()
  endif

  // discern frequency of highest reson depending on separation mode chosen
  if gsepmode == 0 then
  kmax:k = gnum == 1 ? kbf : kbf * abs(sep) * 2
  elseif gsepmode == 1 then
  kmax = kbf * gnum
  else
  kmax = gnum == 1 ? kbf : kbf * (gnum - 1) * abs(sep) * 2
  endif

  // test highest reson frequency.
  // if it is too high, unpleasant noise will be produced so reduce the number of resons then loop back (and test again)
  if kmax > (sr / 5) then                                 // things seems to start to sound unpleasant if resons are placed at frequencies sr/5 or higher
  chnset gnum - 1, "num"                                  // decrement 'Num.' slider...
  kgoto loop                                              // and loop back (in order to test again)
  endif

  kSwitch:k = changed(gscl, gnum, gsepmode)               // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                       // if i-rate variable change trigger is '1'...
  reinit START                                            // begin a reinitialisation pass from label 'start'
  endif
START:

  sepmode:i = i(gsepmode)
  num:i = i(gnum)
  scl:i = i(gscl)

  // CALL resony2 UDO
  resL:a = resony2(sigL, kbf * (gDetune == 1 ? cent(-gDetuneAmt) : 1), gkbw, num, sep, sepmode, scl)
  resR:a = resony2(sigR, kbf * (gDetune == 1 ? cent(-gDetuneAmt) : 1), gkbw, num, sep, sepmode, scl)

  if gDetune == 1 then
  resL += resony2:a(sigL, kbf * cent(gDetuneAmt), gkbw, num, sep, sepmode, scl)
  resR += resony2:a(sigR, kbf * cent(gDetuneAmt), gkbw, num, sep, sepmode, scl)
  endif

  rireturn                                                // return from reinitialisation pass to performance time passes

  if gHPFmode > 1 then
  if gHPFmode == 7 then
  resL = bqrez(resL, kbf * HPF_Ratio, 1 + (gHPFres * 40), 1)
  resR = bqrez(resR, kbf * HPF_Ratio, 1 + (gHPFres * 40), 1)
  else
  if changed:k(gHPFmode) == 1 then
  reinit RESTART_FILTER
  endif
RESTART_FILTER:
  resL = ButhpIt(resL, kbf * HPF_Ratio, i(gHPFmode) - 1)
  resR = ButhpIt(resR, kbf * HPF_Ratio, i(gHPFmode) - 1)
  rireturn
  endif
  endif

  if gLPFmode > 1 then
  LFP_CF:k = limit:k(kbf * LPF_Ratio, 1, sr / 2)
  if gLPFmode == 7 then
  resL = bqrez(resL, LFP_CF, 1 + (gLPFres * 40), 0)
  resR = bqrez(resR, LFP_CF, 1 + (gLPFres * 40), 0)
  else
  if changed:k(gLPFmode) == 1 then
  reinit RESTART_FILTER2
  endif
RESTART_FILTER2:
  resL = ButlpIt(resL, LFP_CF, i(gLPFmode) - 1)
  resR = ButlpIt(resR, LFP_CF, i(gLPFmode) - 1)
  rireturn
  endif
  endif

  if gBPFmode > 1 then
  BFP_CF:k = limit:k(kbf * gBPF_Ratio, 1, sr / 3)
  if changed:k(gBPFmode) == 1 then
  reinit RESTART_FILTER3
  endif
RESTART_FILTER3:
  resL = ButbpIt(resL, BFP_CF, BFP_CF * gBPFBW, i(gBPFmode) - 1)
  resR = ButbpIt(resR, BFP_CF, BFP_CF * gBPFBW, i(gBPFmode) - 1)
  rireturn
  endif
  outs (dcblock2:a(resL * ggain * Env)) * 3.9, (dcblock2:a(resR * ggain * Env)) * 3.9 // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkgain
endin

instr UpdateWidgets
  sep2:k init 24                                          // Separation semitones, -48 to 48
  trig2:k = changed(sep2)
  if trig2 == 1 then
  chnset sep2 / 12, "sep"
  chnset sep2, "sep2N"
  endif

  if changed:k(gsep) == 1 then
  chnset gsep, "sepN"
  endif

  if changed:k(909) == 1 then
  chnset 909, "bfN"
  endif
endin
</CsInstruments>
<CsScore>
i 1               0.1 39.9
i "UpdateWidgets" 0   14  // UPDATE SEPARATION DISPLAY BOX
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
