<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-contrapunctus-modern.csd: Contrapunctus from a Seed
// Julian Peterson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// Try various seeds at compile-time with
// omacro:SEED=N, where N is some number 1-2^32

seed 1

zakinit 16, 16

g_sine@global:i = ftgen(0, 0, 32769, 10, 1)
g_tri@global:i = ftgen(0, 0, 32769, 7, -1, 16384, 1, 16384, -1, 1, -1)

g_pitches@global:i = ftgen(0, 0, 128, -2, 0)

g_VoxDistance@global:k init 8
g_PulseDistance@global:k init 2.5
g_BellGain@global:k init ampdbfs(-96)

opcode CreatePitchTable, i, iiiiiiiio
  // Creates a table of pitches in all octaves for use with the PitchMapper
  i1:i, i2:i, i3:i, i4:i, i5:i, i6:i, i7:i, i8:i, tabnum:i xin
  temptable:i = ftgen(0, 0, 8, -2, i1, i2, i3, i4, i5, i6, i7, i8)
  ii:i = 0
_lowLoop:
  val:i = table:i(ii, temptable)
  id:i = 0
_divisionLoop:
  if val * (2^id) < 40 igoto _exitdivisionLoop
  id = id - 1
  igoto _divisionLoop
_exitdivisionLoop:
  tablew val * (2^(id + 1)), ii, temptable
  ii = ii + 1
  if ii == 8 igoto _exitlowLoop
  igoto _lowLoop
_exitlowLoop:

  outtable:i = ftgen(tabnum, 0, 128, -2, 0)
  oct:i = 0
  ii = 0
_octaveLoop:
  ipitch:i = 0
_pitchLoop:
  val = table:i(ipitch, temptable)
  if val != 0 then
  tablew val * (2^oct), ii, outtable
  ii = ii + 1
  endif
  ipitch = ipitch + 1
  if ipitch == 8 igoto _exitpitchLoop
  igoto _pitchLoop
_exitpitchLoop:
  oct = oct + 1
  if oct == 8 igoto _exitoctaveLoop
  igoto _octaveLoop
_exitoctaveLoop:
  xout outtable
  ftfree temptable, 0
endop

opcode PitchMapper(frq:i, itable:i):i
  // maps the pitch to the closest acceptable neighbor...
  // kmapped PitchMapper kfrq,itableOfPitches

  idiff:i = 22050
  value:i = table:i(0, itable)
  ii:i = 0
_loop:
  test:i = table:i(ii, itable)
  if abs(frq - test) < idiff then
  idiff = abs(frq - test)
  value = test
  endif
  ii = ii + 1
  if ii == ftlen(itable) igoto _exit
  igoto _loop
_exit:
  xout value
endop

opcode PitchMapperK(frq:k, itable:i):k
  // maps the pitch to the closest acceptable neighbor...
  // kmapped PitchMapper kfrq,itableOfPitches

  kdiff:k = 22050
  value:k = table:k(0, itable)
  ki:k = 0
_loop:
  test:k = table:k(ki, itable)
  if abs(frq - test) < kdiff then
  kdiff = abs(frq - test)
  value = test
  endif
  ki = ki + 1
  if ki == ftlen(itable) kgoto _exit
  kgoto _loop
_exit:
  xout value
endop

opcode PolarFilter(kin:k, kstr:k, drag:k):k
  // kval PolarFilter kinput,kstrength (where 1=complete attraction to poles and 0=no attraction), kdrag (general lowpass resistance 0->1)
  kout:k init 0.5
  if (kout <= 0.5) && (kin <= 0.5) then
  kout = kout * drag + kin * (1 - drag)
  elseif (kout <= 0.5) && (kin > 0.5) then
  kout = kout * kstr + kin * (1 - kstr)
  elseif (kout > 0.5) && (kin <= 0.5) then
  kout = kout * kstr + kin * (1 - kstr)
  elseif (kout > 0.5) && (kin > 0.5) then
  kout = kout * drag + kin * (1 - drag)
  endif
  xout kout
endop

instr VoxDistance
  // p3 = duration of change
  // p4 = target
  g_VoxDistance = expseg:k(i(g_VoxDistance), p3, p4)
endin

instr PulseDistance
  // p3 = duration of change
  // p4 = target
  g_PulseDistance = expseg:k(i(g_PulseDistance), p3, p4)
endin

instr BellGain
  // p3 = duration of change
  // p4 = target in db
  g_BellGain = linseg:k(i(g_BellGain), p3, ampdbfs(p4))
endin

instr AlterPitchTable
  set:i = 0
  kcd:k init 0
  kcd = kcd - (1 / kr)
  if kcd <= 0 then
  igoto _skipfirsttimethrough
  reinit _pitchset
_pitchset:
  if set == 0 then
  g_pitches = CreatePitchTable(cpspch(6.00), cpspch(6.02), cpspch(6.03), cpspch(6.07), cpspch(6.10), 0, 0, 0, g_pitches)
  elseif set == 1 then
  g_pitches = CreatePitchTable(cpspch(6.00), cpspch(6.02), cpspch(6.03), cpspch(6.07), cpspch(6.08), 0, 0, 0, g_pitches)
  elseif set == 2 then
  g_pitches = CreatePitchTable(cpspch(6.02), cpspch(6.03), cpspch(6.07), cpspch(6.08), cpspch(6.10), 0, 0, 0, g_pitches)
  elseif set == 3 then
  g_pitches = CreatePitchTable(cpspch(6.02), cpspch(6.03), cpspch(6.05), cpspch(6.08), cpspch(6.11), 0, 0, 0, g_pitches)
  endif
  set = (set + 1) % 4
  rireturn
_skipfirsttimethrough:
  kcd = random:k(8, 12)
  endif
endin

instr AlterPitchTableB
  set:i = 0
  kcd:k init 0
  kcd = kcd - (1 / kr)
  if kcd <= 0 then
  igoto _skipfirsttimethrough
  reinit _pitchset
_pitchset:
  if set == 0 then
  g_pitches = CreatePitchTable(cpspch(6.00), cpspch(6.02), cpspch(6.03), cpspch(6.07), cpspch(6.08), 0, 0, 0, g_pitches)
  elseif set == 1 then
  g_pitches = CreatePitchTable(cpspch(6.002), cpspch(6.02), cpspch(6.028), cpspch(6.06), cpspch(6.087), 0, 0, 0, g_pitches)
  elseif set == 2 then
  g_pitches = CreatePitchTable(cpspch(5.11), cpspch(6.02), cpspch(6.028), cpspch(6.06), cpspch(6.087), 0, 0, 0, g_pitches)
  elseif set == 3 then
  g_pitches = CreatePitchTable(cpspch(5.11), cpspch(6.002), cpspch(6.028), cpspch(6.04), cpspch(6.071), 0, 0, 0, g_pitches)
  elseif set == 4 then
  g_pitches = CreatePitchTable(cpspch(5.10), cpspch(6.01), cpspch(6.028), cpspch(6.071), cpspch(6.087), 0, 0, 0, g_pitches)
  elseif set == 5 then
  g_pitches = CreatePitchTable(cpspch(5.11), cpspch(6.02), cpspch(6.03), cpspch(6.05), cpspch(6.09), 0, 0, 0, g_pitches)
  endif
  set = (set + 1) % 6
  rireturn
_skipfirsttimethrough:
  kcd = random:k(3, 6)
  endif
endin

instr AutoPoint
  xtratim (2 / kr)
  name:i = nstrnum("SpectralGhost")
  inameplus:i = random:i(0.1, 0.9)
  knameplus:k init inameplus
  kcd:k init 0
  kcd = kcd - (1 / kr)
  if kcd <= 0 then
  krand:k = random:k(0, 1)
  krand = PolarFilter(krand, 0.8, 0.3)
  frq:k = PitchMapperK(krand * 900 + 40, g_pitches)
  krand = random:k(0, 1)
  krand = PolarFilter(krand, 0.8, 0.5)
  amp:k = ampdbfs(krand * -16 - 8)
  filt:k = krand * 0.8 + 0.7
  onoff:k = random:k(0, 1)
  event "i", name + knameplus, 0, (onoff < 0.1 ? 1.4 : -1), amp, frq, filt
  if onoff < 0.1 then
  knameplus = random:k(0.1, 0.9)
  kcd = random:k(8, 16)
  kcd = int(kcd) * 0.2
  else
  kcd = random:k(0, 1)
  kcd = PolarFilter(kcd, 0.9, 0)
  kcd = int(kcd * 8 + 1) * 0.2
  endif
  endif

  time:k = timeinsts()
  if time > p3 then
  event "i", name + knameplus, 0, 4.4, ampdbfs(-48), frq, filt
  turnoff
  endif
endin

instr +SpectralGhost
  // p3 = duration, x<0 for note on, x>0 for note off
  // p4 = amplitude
  // p5 = baseFrequency
  // p6 = cutoff as multiple of fundamental

  tie:i = tival()
  if tie == 0 && p3 < 0 then
  kenv:k = linseg:k(0, 0.2, p4, 1, p4)
  lfoenv:k = linseg:k(0, 0.6, 0.005, 1, 0.005)
  elseif tie == 0 && p3 > 0 then
  kenv = linseg:k(0, p3 * 0.2, p4, p3 * 0.6, p4, p3 * 0.2, 0)
  lfoenv = linseg:k(0, 0.6, 0.005, 1, 0.005)
  elseif tie == 1 && p3 < 0 then
  kenv = linseg:k(i(kenv), 0.7, p4, 1, p4)
  elseif tie == 1 && p3 > 0 then
  kenv = linseg:k(i(kenv), p3, 0)
  endif

  tigoto _skiptie
  tie = random:i(-1, 1)
  iL:i = (sqrt(2) / 2) * (cos(tie) - sin(tie))
  iR:i = (sqrt(2) / 2) * (cos(tie) + sin(tie))
  aenv:a = interp(kenv)
  frq:k = port(p5, 0.005, p5)
  kcf:k = port(p6, 0.2, p6)
  shape:k = randi:k(0.1, 0.15)
  spr:k = 0

  dist:k = port(g_VoxDistance, 0.2, i(g_VoxDistance))

  lfospd:k = randi:k(1, 0.2)
  klfo:k = oscil:k(lfoenv, lfospd + 4, g_sine)
  saw1:a = vco(0.2, frq * (1 + klfo) + (spr * 0), 3, 0.11 + shape, g_sine)
  saw2:a = vco(0.2, frq * (1 + klfo) + (spr * 1.1), 3, 0.11 + shape, g_sine)
  saw3:a = vco(0.2, frq * (1 + klfo) + (spr * 1.9), 3, 0.11 + shape, g_sine)
  saw4:a = vco(0.2, frq * (1 + klfo) + (spr * 3.1), 3, 0.11 + shape, g_sine)
  saw5:a = vco(0.2, frq * (1 + klfo) + (spr * 3.9), 3, 0.11 + shape, g_sine)
  saw:a = saw1 + saw2 + saw3 + saw4 + saw5
  flt:a = butterlp(saw, kcf * frq)
  flt = balance(flt, saw)
  flt = flt * aenv
  dry:a = flt / (dist^2)
  wet:a = flt / dist
  fltL:a, fltR:a hilbert dry

  aL:a = dry * iL
  aR:a = dry * iR
  outs aL * 1.8, aR * 1.8
  wetL:a, wetR:a hilbert wet
  zawm wetL, 14
  zawm wetR, 15
_skiptie:
endin

instr PulseController
  kcd:k init 0
  kcd = kcd - (1 / kr)
  if kcd <= 0 then
  bass:k = random:k(40, 80)
  bass = PitchMapperK(bass, g_pitches)
  amp:k = random:k(0, 1)
  amp = PolarFilter(amp, 0.8, 0.3)
  amp = ampdbfs(amp * -12 - 12)
  frq:k = random:k(300, 800)
  band:k = random:k(300, 400)
  kcd = random:k(0, 1)
  kcd = PolarFilter(kcd, 0.3, 0)
  kcd = int(kcd * 8 + 6) * 0.4
  event "i", "ChordPulse", 0, kcd, amp, bass, frq, band
  endif
endin

instr +ChordPulse
  // p3 = duration of pulsed event
  // p4 = amplitude
  // p5 = frequency of pluck
  // p6 = center frequency of pulse
  // p7 = bandwidth

  // pluck component
  excite:a = linseg:a(0, 0.002, 1, 0.004, -1, 0.006, 0, 1, 0)
  frq:k = linseg:k(p5 * 1.01, 0.05, p5, 1, p5)
  astr:a = streson(excite, frq, 0.995)
  alp:a = butterlp(astr, p5 * 8)
  astr = balance(alp, astr * p4 * 0.5)
  kclip:k = linseg:k(1, p3 - 0.02, 1, 0.02, 0)
  astr = astr * kclip

  // pulse component
  frq1:i = random:i(p7 / -2, p7 / 2)
  frq1 = PitchMapper(frq1 + p6, g_pitches)
  frq2:i = random:i(p7 / -2, p7 / 2)
  frq2 = PitchMapper(frq2 + p6, g_pitches)
  frq3:i = random:i(p7 / -2, p7 / 2)
  frq3 = PitchMapper(frq3 + p6, g_pitches)
  frq4:i = random:i(p7 / -2, p7 / 2)
  frq4 = PitchMapper(frq4 + p6, g_pitches)
  frq5:i = random:i(p7 / -2, p7 / 2)
  frq5 = PitchMapper(frq5 + p6, g_pitches)

  pulse:a = phasor:a(10)
  pulse = butterlp(1 - pulse, 20)
  env:a = linseg:a(0, 0.001, p4 * 0.5, p3 - 0.001, 0)
  vox1:a = vco(0.2, frq1, 1, 0.5, g_sine)
  vox1 = butterlp(vox1, frq1 * 2)
  vox2:a = vco(0.2, frq2, 1, 0.5, g_sine)
  vox2 = butterlp(vox2, frq2 * 2)
  vox3:a = vco(0.2, frq3, 1, 0.5, g_sine)
  vox3 = butterlp(vox3, frq3 * 2)
  vox4:a = vco(0.2, frq4, 1, 0.5, g_sine)
  vox4 = butterlp(vox4, frq4 * 2)
  vox5:a = vco(0.2, frq5, 1, 0.5, g_sine)
  vox5 = butterlp(vox5, frq5 * 2)

  vox:a = (vox1 + vox2 + vox3 + vox4 + vox5) * pulse * env
  mix:a = vox + astr
  dry:a = mix / (g_PulseDistance^2)
  wet:a = mix / (g_PulseDistance^2)
  outs dry * 1.8, dry * 1.8
  zawm wet, 14
endin

instr HarmBellController
  // p3 = duration
  // p4 = fundamental pitch
  // p5 = mode (determines possible transpositions of pitch index)
  // p6 = db level of loudest harmonic per series

  dominant:i = ftgen(0, 0, 4, -2, 0.00, 0.04, 0.07, 0.10) // the terms dominant and minor
  minor:i = ftgen(0, 0, 4, -2, 0.00, 0.03, 0.07, 0.12)    // are no longer really valid...

  Female:i = 1                                            // zak channels for panning control
  Male:i = 2
  NumTones:i = 32
  detune:i = 1.01

  mal:k init 0
  mal = mal - (1 / kr)
  fem:k init 0
  fem = fem - (1 / kr)

  if mal <= 0 then
  if p5 == 0 then
  fund:k = cpspch(p4)
  elseif p5 == 1 then
  trans:k = random:k(-4, 4)
  trans = table:k(int(trans), dominant)
  fund = cpspch(p4 + trans)
  elseif p5 == 2 then
  trans = random:k(-4, 4)
  trans = table:k(int(trans), minor)
  fund = cpspch(p4 + trans)
  endif
  dir:k = random:k(0, 1)
  ki:k = 0
  tim:k = random:k(1, 4)
  tim = int(tim) * 0.1
_maleLoop:
  if dir < 0.5 then
  frq:k = ki + 1
  if frq >= 1 then
  if p5 == 0 then
  freq:k = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  event "i", "SineBells", ki * tim, 5, ampdbfs(p6 - ki), freq, Male
  elseif frq < 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  frq = 1 / (frq - 2)
  event "i", "SineBells", ki * tim, 5, ampdbfs(p6 - ki), freq, Male
  endif
  elseif dir >= 0.5 then
  frq = ki + 1
  if frq >= 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  event "i", "SineBells", (NumTones - ki) * tim, 5, ampdbfs(p6 - ki), freq, Male
  elseif frq < 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  frq = 1 / (frq - 2)
  event "i", "SineBells", (NumTones - ki) * tim, 5, ampdbfs(p6 - ki), freq, Male
  endif
  endif
  ki = ki + 1
  if ki == NumTones kgoto _exitMaleLoop
  kgoto _maleLoop
_exitMaleLoop:
  mal = random:k(8, 15)
  mal = int(mal) * 0.6
  endif

  if fem <= 0 then
  if p5 == 0 then
  fund = cpspch(p4)
  elseif p5 == 1 then
  trans = random:k(-4, 4)
  trans = table:k(int(trans), dominant)
  fund = cpspch(p4 + trans)
  elseif p5 == 2 then
  trans = random:k(-4, 4)
  trans = table:k(int(trans), minor)
  fund = cpspch(p4 + trans)
  endif
  dir = random:k(0, 1)
  ki = 0
  tim = random:k(1, 4)
  tim = int(tim) * 0.1
_femaleLoop:
  if dir < 0.5 then
  frq = ki + 1
  if frq >= 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  event "i", "SineBells", ki * tim, 5, ampdbfs(p6 - ki), freq * detune, Female
  elseif frq < 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  frq = 1 / (frq - 2)
  event "i", "SineBells", ki * tim, 5, ampdbfs(p6 - ki), freq * detune, Female
  endif
  elseif dir >= 0.5 then
  frq = ki + 1
  if frq >= 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  event "i", "SineBells", (NumTones - ki) * tim, 5, ampdbfs(p6 - ki), freq * detune, Female
  elseif frq < 1 then
  if p5 == 0 then
  freq = PitchMapperK(fund * frq, g_pitches)
  else
  freq = fund * frq
  endif
  frq = 1 / (frq - 2)
  event "i", "SineBells", (NumTones - ki) * tim, 5, ampdbfs(p6 - ki), freq * detune, Female
  endif
  endif
  ki = ki + 1
  if ki == NumTones kgoto _exitFemaleLoop
  kgoto _femaleLoop
_exitFemaleLoop:
  fem = random:k(8, 15)
  fem = int(fem) * 0.6
  endif

  kpan:k = random:k(0, 1)
  if kpan < 0.005 then
  kpan = random:k(-1, 1)
  zkw kpan, Male
  zkw -1 * kpan, Female
  endif
endin

instr +SineBells
  // p3 = duration
  // p4 = amplitude
  // p5 = frequency
  // p6 = zak channel for panning location

  ipan:i = zir(p6)
  kpan:k = zkr(p6)
  kpan = port(kpan, 1, ipan)
  rt2o2:i = sqrt(2) / 2
  kL:k = rt2o2 * (cos(kpan) - sin(kpan))
  kR:k = rt2o2 * (cos(kpan) + sin(kpan))

  env:a = expseg:a(0.001, 0.005, p4, p3 - 0.005, 0.0001)
  snd:a = oscili:a(env * i(g_BellGain), p5, g_sine)
  outs (snd * kL) * 1.8, (snd * kR) * 1.8
endin

instr +Reverb
  // p3 = duration
  // p4 = feedback level
  // p5 = lowpass filter cutoff in hz
  // p6 = post-gain in db

  fadein:a = linseg:a(0, 0.001, 1, 1, 1)
  inL:a = zar(14)
  inL = inL * fadein
  inR:a = zar(15)
  inR = inR * fadein
  zacl 14, 15

  inL = atone(inL, 100)
  inR = atone(inR, 100)

  inL = tone(inL, 12000)
  inR = tone(inR, 12000)

  outL:a, outR:a reverbsc inL, inR, p4, p5
  outs (outL * ampdbfs(p6)) * 1.8, (outR * ampdbfs(p6)) * 1.8
endin
</CsInstruments>
<CsScore>
// MIXING BOARD
i "Reverb"      0     36 0.94 2000 -24  // turn on global reverb
i "VoxDistance" 0.001 30 2  // fade in vox

// HAMONIC CONSTRUCTION
i "AlterPitchTable" 0 36

// INSTRUMENT ACTIVATION
i "AutoPoint" 0  36
i "AutoPoint" 20 20
i "AutoPoint" 30 10

// EOF
</CsScore>
</CsoundSynthesizer>
