<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-joaquin-objects-modern.csd: Instruments as Objects
// Jacob Joaquin. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 65537, -7, 0, 16384, 1, 32768, -1, 16386, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 65537, -7, 1, 32768, 1, 0, -1, 32768, -1)  // Square
Tab4@global:i = ftgen(4, 0, 65537, -7, -1, 65526, 1)  // Saw Up
Tab5@global:i = ftgen(5, 0, 65537, 21, 1)  // White Noise
Tab10@global:i = ftgen(10, 0, 65537, 10, 1, 0, -0.090909, 0, 0.052632, 0, -0.037037, 0, 0.028571)  // Band-limited Triangle
Tab11@global:i = ftgen(11, 0, 65537, 10, 1, 0, 0.333333, 0, 0.2, 0, 0.142857, 0, 0.111111)  // Band-limited Square
Tab12@global:i = ftgen(12, 0, 65537, 10, 1, 0.5, 0.333333, 0.25, 0.2, 0.166667, 0.142857, 0.125, 0.111111)  // Band-limited Saw
Tab22@global:i = ftgen(22, 0, 9, -2, 12, 9, 4, 0, 12, 9, 4, 11)
Tab23@global:i = ftgen(23, 0, 9, -2, 12, 7, 7, -2, 3, 3, -2, 5)
Tab50@global:i = ftgen(50, 0, 513, -7, 1, 32, -1, 480, -1)  // Window for perc amp
Tab51@global:i = ftgen(51, 0, 4096, -7, 1, 2000, 1, 48, -1, 2000, -1, 48, 1)  // Window for lead amp output gating
Tab52@global:i = ftgen(52, 0, 5, -7, 440, 880, 262, 100)

// Create new Object.Member
opcode objnew_i(Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chn_k Sname, 3
endop

opcode objnew_k(Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chn_k Sname, 3
endop

opcode objnew_a(Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chn_a Sname, 3
endop

opcode objnew_S(Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chn_S Sname, 3
endop

// Set value of Object.Member
opcode objset_i(ival:i, Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chnset ival, Sname
endop

opcode objset_k(kval:k, Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chnset kval, Sname
endop

opcode objset_a(aval:a, Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chnset aval, Sname
endop

opcode objset_S(Sval:S, Sobject:S, Smember:S):void
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  chnset Sval, Sname
endop

// Get value from Object.Member

opcode objget_i(Sobject:S, Smember:S):i
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  iout:i = chnget:i(Sname)
  xout iout
endop

opcode objget_k(Sobject:S, Smember:S):k
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  kout:k = chnget:k(Sname)
  xout kout
endop

opcode objget_a(Sobject:S, Smember:S):a
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  aout:a = chnget:a(Sname)
  xout aout
endop

opcode objget_S, S, SS
  Sobject:S, Smember:S xin
  Sname:S = sprintf("%s.%s", Sobject, Smember)
  Sout:S = chnget:S(Sname)
  xout Sout
endop

// Instrument Definitions

// Tempo

instr 1
  Sobject:S = strget(p4)

  // Create members of Sobject
  objnew_k Sobject, "kPitch"
  objnew_k Sobject, "kPitchMod"
  objnew_k Sobject, "kOsc1Transpose"
  objnew_k Sobject, "kOsc1TransposeMod"
  objnew_k Sobject, "kOsc1Waveform"
  objnew_k Sobject, "kOsc1Amplitude"
  objnew_k Sobject, "kOsc1AmplitudeMod"
  objnew_k Sobject, "kOsc2Transpose"
  objnew_k Sobject, "kOsc2TransposeMod"
  objnew_k Sobject, "kOsc2Waveform"
  objnew_k Sobject, "kOsc2Amplitude"
  objnew_k Sobject, "kOsc2AmplitudeMod"
  objnew_k Sobject, "kFilterMode"
  objnew_k Sobject, "kFilterModeMod"
  objnew_k Sobject, "kFilterFreq"
  objnew_k Sobject, "kFilterFreqMod"
  objnew_k Sobject, "kFilterRes"
  objnew_k Sobject, "kFilterResMod"
  objnew_k Sobject, "kAmplitude"
  objnew_k Sobject, "kAmplitudeMod"
  objnew_k Sobject, "kAmpAttack"
  objnew_k Sobject, "kAmpRelease"
  objnew_k Sobject, "kAmpEnv"
  objnew_k Sobject, "kAmpEnvCurve"
  objnew_a Sobject, "aAudioOut"

  // Set default values for members
  objset_i 0, Sobject, "kPitch"
  objset_i 0, Sobject, "kPitchMod"
  objset_i 0, Sobject, "kOsc1Transpose"
  objset_i 0, Sobject, "kOsc1TransposeMod"
  objset_i 1, Sobject, "kOsc1Waveform"
  objset_i 1, Sobject, "kOsc1Amplitude"
  objset_i 1, Sobject, "kOsc1AmplitudeMod"
  objset_i 0, Sobject, "kOsc2Transpose"
  objset_i 0, Sobject, "kOsc2TransposeMod"
  objset_i 1, Sobject, "kOsc2Waveform"
  objset_i 1, Sobject, "kOsc2Amplitude"
  objset_i 1, Sobject, "kOsc2AmplitudeMod"
  objset_i 0, Sobject, "kFilterMode"
  objset_i 0, Sobject, "kFilterModeMod"
  objset_i 22050, Sobject, "kFilterFreq"
  objset_i 0, Sobject, "kFilterFreqMod"
  objset_i 0.0, Sobject, "kFilterRes"
  objset_i 0.0, Sobject, "kFilterResMod"
  objset_i 0.0, Sobject, "kAmplitude"
  objset_i 1.0, Sobject, "kAmplitudeMod"
  objset_i 2.0, Sobject, "kAmpAttack"
  objset_i 6.0, Sobject, "kAmpRelease"
  objset_i 0, Sobject, "kAmpEnv"
  objset_i 2, Sobject, "kAmpEnvCurve"
endin

instr 2
  Sobject:S = strget(p4)

  // Create members of Sobject
  objnew_S Sobject, "SaAudioIn"
  objnew_k Sobject, "kFreq"
  objnew_k Sobject, "kFreqMod"
  objnew_k Sobject, "kTable"
  objnew_k Sobject, "kMix"
  objnew_k Sobject, "kMixMod"
  objnew_a Sobject, "aAudioOut"

  // Set Default Internal Parameters
  objset_i 440, Sobject, "kFreq"
  objset_i 0, Sobject, "kFreqMod"
  objset_i 1, Sobject, "kTable"
  objset_i 0.5, Sobject, "kMix"
  objset_i 0, Sobject, "kMixMod"
endin

instr 3
  Sobject:S = strget(p4)

  // Create members of Sobject
  objnew_S Sobject, "SaAudioIn"
  objnew_k Sobject, "kTime"
  objnew_k Sobject, "kTimeMod"
  objnew_k Sobject, "kDiffuse"
  objnew_k Sobject, "kDiffuseMod"
  objnew_k Sobject, "kMix"
  objnew_k Sobject, "kMixMod"
  objnew_a Sobject, "aAudioOut"

  // Set Default Internal Parameters
  objset_i 1, Sobject, "kTime"
  objset_i 0, Sobject, "kTimeMod"
  objset_i 0, Sobject, "kDiffuse"
  objset_i 0, Sobject, "kDiffuseMod"
  objset_i 0.5, Sobject, "kMix"
  objset_i 0, Sobject, "kMixMod"
endin

instr 4
  Sobject:S = strget(p4)

  // Create members of Sobject
  objnew_S Sobject, "SaAudioIn"
  objnew_k Sobject, "kAmp"
  objnew_k Sobject, "kAmpMod"
  objnew_k Sobject, "kPan"
  objnew_k Sobject, "kPanMod"
  objnew_a Sobject, "aAudioOut"

  // Set Default Internal Parameters
  objset_i 1, Sobject, "kAmp"
  objset_i 0, Sobject, "kAmpMod"
  objset_i 0.5, Sobject, "kPan"
  objset_i 0, Sobject, "kPanMod"
endin

instr 5
  Smember:S = strget(p4)

  // Parse Smember
  istrlen:i = strlen(Smember)
  delimiter:i = strindex(Smember, ":")
  Sobject:S = strsub(Smember, 0, delimiter)
  SmodSource:S = strsub(Smember, delimiter + 1, istrlen)
  chnset SmodSource, Sobject
endin

instr 6
  Smember:S = strget(p4)
  value:i = p5
  chnset value, Smember
endin

instr 7
  dur:i = p3
  Smember:S = strget(p4)
  value:i = p5
  steepness:i = p6
  oldvalue:i = chnget:i(Smember)

  if (steepness == 1.0) kgoto line

  kphasor:k = phasor:k(1 / dur)
  kline:k = expcurve(kphasor, steepness)

  kgoto end

line:

  kline = line:k(0, dur, 1)

end:

  kline = kline * (value - oldvalue) + oldvalue
  chnset kline, Smember
endin

instr 8
  dur:i = p3
  Smember:S = strget(p4)
  value1:i = p5
  value2:i = p6
  steepness:i = p7
  get:k = chnget:k(Smember)

  if (steepness == 1.0) kgoto line

  kphasor:k = phasor:k(1 / dur)
  kline:k = expcurve(kphasor, steepness)

  kgoto end

line:

  kline = line:k(0, dur, 1)

end:

  kline = kline * (value2 - value1) + value1
  chnset kline + get, Smember
endin

instr 9
  dur:i = p3
  Smember:S = strget(p4)
  freq:i = p5  // In Beats
  shape:i = p6
  imin:i = p7
  imax:i = p8
  phase:i = p9
  get:k = chnget:k(Smember)

  koscil:k = oscil:k(0.5, freq * 135 / 60, shape, phase)
  koscil = (koscil + 0.5) * (imax - imin) + imin
  chnset koscil + get, Smember
endin

instr 10
  dur:i = p3
  Smember:S = strget(p4)
  freq:i = p5
  imin:i = p6
  imax:i = p7
  distribution:i = p8
  get:k = chnget:k(Smember)

  krnd:k = randh:k(0.5, freq * 135 / 60)
  krnd = (krnd + 0.5)

  if (distribution <= 1.0) kgoto skip

  krnd = expcurve(krnd, distribution)

skip:

  krnd = krnd * (imax - imin) + imin
  chnset krnd + get, Smember
endin

instr 11
  dur:i = p3
  Smember:S = strget(p4)
  freq:i = p5
  itable:i = p6
  get:k = chnget:k(Smember)

  clock:k = phasor:k(freq * 135 / 60 / tableng(itable))
  pattern:k = table:k(clock, itable, -1)
  chnset pattern + get, Smember
endin

instr 12
  dur:i = p3
  Smember:S = strget(p4)
  pch:i = cpspch(p5)

  attack:k = objget_k(Smember, "kAmpAttack")
  krelease:k = objget_k(Smember, "kAmpRelease")
  ampEnv:k = objget_k(Smember, "kAmpEnv")

  ampEnv = ampEnv + 1 / attack / kr + 1 / krelease / kr
  ampEnv = limit:k(ampEnv, 0, 1)

  objset_i pch, Smember, "kPitch"
  objset_k ampEnv, Smember, "kAmpEnv"
endin

instr 13
  dur:i = p3
  Sobject:S = strget(p4)

  kpitch:k = objget_k(Sobject, "kPitch")
  pitchMod:k = objget_k(Sobject, "kPitchMod")
  transpose1:k = objget_k(Sobject, "kOsc1Transpose")
  transposeMod1:k = objget_k(Sobject, "kOsc1TransposeMod")
  waveform1:k = objget_k(Sobject, "kOsc1Waveform")
  osc1Amp:k = objget_k(Sobject, "kOsc1Amplitude")
  osc1AmpMod:k = objget_k(Sobject, "kOsc1AmplitudeMod")
  transpose2:k = objget_k(Sobject, "kOsc2Transpose")
  transposeMod2:k = objget_k(Sobject, "kOsc2TransposeMod")
  waveform2:k = objget_k(Sobject, "kOsc2Waveform")
  osc2Amp:k = objget_k(Sobject, "kOsc2Amplitude")
  osc2AmpMod:k = objget_k(Sobject, "kOsc2AmplitudeMod")
  filterMode:k = objget_k(Sobject, "kFilterMode")
  filterModeMod:k = objget_k(Sobject, "kFilterModeMod")
  filterFreq:k = objget_k(Sobject, "kFilterFreq")
  filterFreqMod:k = objget_k(Sobject, "kFilterFreqMod")
  filterRes:k = objget_k(Sobject, "kFilterRes")
  filterResMod:k = objget_k(Sobject, "kFilterResMod")
  amplitude:k = objget_k(Sobject, "kAmplitude")
  amplitudeMod:k = objget_k(Sobject, "kAmplitudeMod")
  ampRelease:k = objget_k(Sobject, "kAmpRelease")
  ampEnv:k = objget_k(Sobject, "kAmpEnv")
  ampEnvCurve:k = objget_k(Sobject, "kAmpEnvCurve")

  // Oscillator
  osc1:a = oscilikt:a(1, (kpitch) * 2^((transpose1 + transposeMod1 + pitchMod) / 12), waveform1, -1)
  osc2:a = oscilikt:a(1, (kpitch) * 2^((transpose2 + transposeMod2 + pitchMod) / 12), waveform2, -1)
  osc:a = (osc1 * osc1Amp * osc1AmpMod + osc2 * osc2Amp * osc2AmpMod) * 0.5

  // Filter
  alp:a = moogladder(osc, filterFreq + filterFreqMod, filterRes + filterResMod, 0)
  ahp:a = buthp(osc, filterFreq + filterFreqMod)
  filter:a = alp * (1 - (filterMode + filterModeMod)) + ahp * (filterMode + filterModeMod)

  // Amplifier
  ampEnvFunction:k = expcurve(ampEnv, ampEnvCurve)
  vca:a = filter * (amplitude * amplitudeMod) * ampEnvFunction

  // Output
  objset_a vca, Sobject, "aAudioOut"

  // Setup for next pass
  objset_k 0, Sobject, "kPitchMod"
  objset_k 0, Sobject, "kOsc1TransposeMod"
  objset_k 0, Sobject, "kOsc2TransposeMod"
  objset_k 1, Sobject, "kOsc1AmplitudeMod"
  objset_k 1, Sobject, "kOsc2AmplitudeMod"
  objset_k 0, Sobject, "kFilterModeMod"
  objset_k 0, Sobject, "kFilterFreqMod"
  objset_k 0, Sobject, "kFilterResMod"
  objset_k 1, Sobject, "kAmplitudeMod"
  ampEnv = ampEnv - 1 / ampRelease / kr
  ampEnv = limit:k(ampEnv, 0, 1)
  objset_k ampEnv, Sobject, "kAmpEnv"
endin

instr 14
  Sobject:S = strget(p4)

  SaaudioIn:S = objget_S(Sobject, "SaAudioIn")
  audioIn:a = chnget:a(SaaudioIn)
  freq:k = objget_k(Sobject, "kFreq")
  freqMod:k = objget_k(Sobject, "kFreqMod")
  ktable:k = objget_k(Sobject, "kTable")
  mix:k = objget_k(Sobject, "kMix")
  mixMod:k = objget_k(Sobject, "kMixMod")

  mix = mix + mixMod
  mix = limit:k(mix, 0, 1)

  a1:a = oscilikt:a(1, freq + freqMod, ktable)
  a1 = audioIn * (1 - mix) + audioIn * a1 * mix

  objset_k 0, Sobject, "kFreqMod"
  objset_k 0, Sobject, "kMixMod"
  objset_a a1, Sobject, "aAudioOut"
endin

instr 15
  Sobject:S = strget(p4)

  SaaudioIn:S = objget_S(Sobject, "SaAudioIn")
  audioIn:a = chnget:a(SaaudioIn)
  time:k = objget_k(Sobject, "kTime")
  timeMod:k = objget_k(Sobject, "kTimeMod")
  diffuse:k = objget_k(Sobject, "kDiffuse")
  diffuseMod:k = objget_k(Sobject, "kDiffuseMod")
  mix:k = objget_k(Sobject, "kMix")
  mixMod:k = objget_k(Sobject, "kMixMod")

  diffuse = diffuse + diffuseMod
  diffuse = limit:k(diffuse, 0, 1)

  mix = mix + mixMod
  mix = limit:k(mix, 0, 1)

  areverb:a = nreverb(audioIn, time + timeMod, diffuse)
  audioOut:a = audioIn * (1 - mix) + areverb * mix

  objset_a audioOut, Sobject, "aAudioOut"

  // Setup for next pass
  objset_k 0, Sobject, "kTimeMod"
  objset_k 0, Sobject, "kMixMod"
endin

instr 16
  Sobject:S = strget(p4)

  SaaudioIn:S = objget_S(Sobject, "SaAudioIn")
  audioIn:a = chnget:a(SaaudioIn)
  amp:k = objget_k(Sobject, "kAmp")
  ampMod:k = objget_k(Sobject, "kAmpMod")
  kpan:k = objget_k(Sobject, "kPan")
  panMod:k = objget_k(Sobject, "kPanMod")

  audioIn = audioIn * (amp * ampMod) * 0dbfs

  kpan = kpan + panMod
  kpan = limit:k(kpan, 0, 1)

  left:a = audioIn * (1 - kpan)
  right:a = audioIn * kpan

  outs left, right

  objset_k 1, Sobject, "kAmpMod"
  objset_k 0, Sobject, "kPanMod"
endin
</CsInstruments>
<CsScore>
// Instrument Definitions

// Tempo

// f-tables

// Waveforms

// Note Patterns

// f23 0 9 -2 12 7 3 -2 -2 12 7 0
// f23 0 9 -2 12 7 7 -2 3 3 12 0

// Windows

// Half second delay before starting audio

s

s

// Tempo

t 0 135

// Create Objects

i 1 0 1 "perc"
i 4 0 1 "percOut"
i 1 0 1 "lead"
i 2 0 1 "leadRing"
i 3 0 1 "leadVerb"
i 4 0 1 "leadOutput"

// Turn on Objects

i 13 0 77 "perc"
i 16 0 77 "percOut"
i 13 0 77 "lead"
i 14 0 77 "leadRing"
i 15 0 77 "leadVerb"
i 16 0 77 "leadOutput"

// Assemble Audio Chain

i 5 0 1 "percOut.SaAudioIn:perc.aAudioOut"
i 5 0 1 "leadRing.SaAudioIn:lead.aAudioOut"
i 5 0 1 "leadVerb.SaAudioIn:leadRing.aAudioOut"
i 5 0 1 "leadOutput.SaAudioIn:leadVerb.aAudioOut"

// Set Initial Parameter

// synth

i 6 0 1 "lead.kOsc1Waveform"  2
i 6 0 1 "lead.kOsc2Waveform"  2
i 6 0 1 "lead.kOsc2Transpose" 0.1
i 6 0 1 "lead.kOsc1Amplitude" 1
i 6 0 1 "lead.kOsc2Amplitude" 1
i 6 0 1 "lead.kAmplitude"     0.25
i 6 0 1 "lead.kAmpAttack"     0.05
i 6 0 1 "lead.kAmpRelease"    3
i 6 0 1 "lead.kAmpEnvCurve"   10000

i 6 0 1 "perc.kOsc1Waveform"  5
i 6 0 1 "perc.kOsc2Waveform"  2
i 6 0 1 "perc.kOsc2Transpose" 0
i 6 0 1 "perc.kOsc1Amplitude" 1
i 6 0 1 "perc.kOsc2Amplitude" 1.25
i 6 0 1 "perc.kFilterMode"    0.9
i 6 0 1 "perc.kFilterFreq"    100
i 6 0 1 "perc.kAmplitude"     0.25
i 6 0 1 "perc.kAmpAttack"     0.001
i 6 0 1 "perc.kAmpRelease"    0.01
i 6 0 1 "perc.kAmpEnvCurve"   10000

// fx

i 6 0 1 "leadRing.kMix"  0
i 6 0 1 "leadRing.kFreq" 440

i 6 0 1 "leadVerb.kMix"     0.1
i 6 0 1 "leadVerb.kTime"    1
i 6 0 1 "leadVerb.kDiffuse" 0.5

// mixers

i 6 0 1 "leadOutput.kAmp" 3
i 6 0 1 "percOut.kAmp"    2.5

// Synth Music Demo

// Measures 1 - 8

i 6  0  1     "percOut.kPan"       0.7
i 9  17 11    "perc.kAmplitudeMod" 0.5  50 -1 0 0
i 12 17 10.25 "perc"               8.00

i 9  28 0.5  "perc.kAmplitudeMod" 0.5  50 -1 0 0
i 12 28 0.25 "perc"               8.00

i 11 0 28 "lead.kPitchMod" 4 22

i 12 0  1 "lead" 7.00
i 12 4  . "lead" 7.07
i 12 8  . "lead" 7.09
i 12 12 . "lead" 7.04
i 12 16 . "lead" 7.00
i 12 20 . "lead" 7.07
i 12 24 . "lead" 7.09

i 6 28 1 "lead.kOsc1Waveform"  4
i 6 28 1 "lead.kOsc2Waveform"  4
i 6 28 1 "lead.kOsc1Transpose" -0.1
i 6 28 1 "lead.kOsc2Transpose" 0.1
i 6 28 1 "lead.kFilterMode"    0
i 6 28 1 "lead.kFilterFreq"    1200
i 6 28 1 "lead.kFilterRes"     0.9
i 6 28 1 "lead.kAmplitude"     0.3
i 7 28 4 "leadVerb.kMixMod"    0.8  2

i 12 28 4 "lead" 5.00

i 9 30 2 "leadOutput.kPanMod" 8 1  -0.25 0.25 0
i 8 30 2 "lead.kPitchMod"     0 48 2

// Measures 9 - 17

i 9 31 33 "perc.kAmplitudeMod" 0.5 50 -1 0 0

i 12 31 32.5 "perc" 8.00

i 6 32 1 "lead.kOsc1Waveform"  2
i 6 32 1 "lead.kOsc2Waveform"  3
i 6 32 1 "lead.kOsc2Transpose" 0.1
i 6 32 1 "lead.kOsc1Amplitude" 1
i 6 32 1 "lead.kOsc2Amplitude" .25
i 6 32 1 "lead.kFilterMode"    0
i 6 32 1 "lead.kFilterFreq"    22000
i 6 32 1 "lead.kFilterRes"     0.0
i 6 32 1 "lead.kAmplitude"     0.25
i 6 32 1 "lead.kAmpAttack"     0.05
i 6 32 1 "lead.kAmpRelease"    3
i 6 32 1 "lead.kAmpEnvCurve"   10000

i 6  32 1   "leadVerb.kMix"      0.1
i 6  32 1   "leadVerb.kTime"     1
i 7  32 0.1 "leadVerb.kMixMod"   0.1
i 6  32 1   "leadOutput.kPan"    0.4
i 9  32 32  "leadOutput.kPanMod" 0.333 1  -0.15 0.15 0
i 11 32 32  "lead.kPitchMod"     4     23

i 7  32 32 "leadRing.kFreq"    1000 2
i 9  32 32 "leadRing.kFreqMod" 2    3  0 440 0
i 11 32 32 "leadRing.kFreqMod" 1    52

i 12 32   2.5 "lead"             7.00
i 6  34.5 1   "leadRing.kMix"    1
i 8  34   2   "leadVerb.kMixMod" 0    0.4 2

i 12 36   2.5 "lead"             7.05
i 6  36   1   "leadRing.kMix"    0
i 6  38.5 1   "leadRing.kMix"    1
i 8  38   2   "leadVerb.kMixMod" 0    0.4 2

i 12 40   2.5 "lead"             7.00
i 6  40   1   "leadRing.kMix"    0
i 6  42.5 1   "leadRing.kMix"    1
i 8  42   2   "leadVerb.kMixMod" 0    0.4 2

i 12 44 2.5 "lead"               7.07
i 6  44 1   "leadRing.kMix"      0
i 8  46 2   "leadVerb.kMixMod"   0    0.4 2
i 9  46 2   "leadOutput.kAmpMod" 5    51  0 1 0.0

i 9 48 16 "lead.kOsc2TransposeMod" 1 3 7 12 0

i 12 48 2.5 "lead"             7.00
i 8  50 2   "leadRing.kMixMod" 0    0.7 2
i 8  50 2   "leadVerb.kMixMod" 0    0.9 2

i 12 52 2.5 "lead"             7.05
i 8  54 2   "leadRing.kMixMod" 0    0.7 2
i 8  54 2   "leadVerb.kMixMod" 0    0.9 2

i 12 56 2.5 "lead"             7.00
i 8  58 2   "leadRing.kMixMod" 0    0.7 2
i 8  58 2   "leadVerb.kMixMod" 0    0.9 2

i 12 60 2.5 "lead"               7.07
i 8  62 2   "leadRing.kMixMod"   0    0.7 2
i 8  62 2   "leadVerb.kMixMod"   0    0.9 2
i 9  62 2   "leadOutput.kAmpMod" 3.3  51  0 1 0.0

i 6 64 1 "lead.kOsc1Waveform"  4
i 6 64 1 "lead.kOsc2Waveform"  4
i 6 64 1 "lead.kOsc1Transpose" -0.1
i 6 64 1 "lead.kOsc2Transpose" 0.1
i 6 64 1 "lead.kOsc1Amplitude" 1
i 6 64 1 "lead.kOsc2Amplitude" 1
i 6 64 1 "lead.kFilterMode"    0
i 6 64 1 "lead.kFilterFreq"    1200
i 6 64 1 "lead.kFilterRes"     0.9
i 6 64 1 "lead.kAmpRelease"    6

i 12 64 4 "lead" 5.00

i 7 68 7 "lead.kFilterFreq" 50 100

i 6 64 1 "perc.kOsc1Waveform"  5
i 6 64 1 "perc.kOsc2Waveform"  5
i 6 64 1 "perc.kOsc2Transpose" 0
i 6 64 1 "perc.kOsc1Amplitude" 1
i 6 64 1 "perc.kOsc2Amplitude" 1
i 6 64 1 "perc.kFilterMode"    0
i 6 64 1 "perc.kFilterFreq"    100
i 6 64 1 "perc.kFilterRes"     0.9
i 6 64 1 "perc.kAmplitude"     0.125
i 6 64 1 "perc.kAmpAttack"     0.05
i 6 64 1 "perc.kAmpRelease"    0.25
i 6 64 1 "perc.kAmpEnvCurve"   2

i 6  64 1  "percOut.kPan"        0
i 7  64 2  "perc.kAmplitude"     0.125 2
i 10 64 12 "perc.kFilterFreqMod" 2     0 2000 2
i 10 64 12 "percOut.kPanMod"     2     0 1    2
i 7  66 10 "perc.kAmplitude"     0     2

i 12 64   0.1 "perc" 7.00
i 12 64.5 .   "perc" .
i 12 65   .   "perc" .
i 12 65.5 .   "perc" .
i 12 66   .   "perc" .
i 12 66.5 .   "perc" .
i 12 67   .   "perc" .
i 12 67.5 .   "perc" .
i 12 68   .   "perc" .
i 12 68.5 .   "perc" .
i 12 69   .   "perc" .
i 12 69.5 .   "perc" .
i 12 70   .   "perc" .
i 12 70.5 .   "perc" .
i 12 71   .   "perc" .
i 12 71.5 .   "perc" .
i 12 72   .   "perc" .
i 12 72.5 .   "perc" .
i 12 73   .   "perc" .
i 12 73.5 .   "perc" .
i 12 74   .   "perc" .
i 12 74.5 .   "perc" .
i 12 75   .   "perc" .
i 12 75.5 .   "perc" .
i 12 76   .   "perc" .
i 12 76.5 .   "perc" .

e 77
</CsScore>
</CsoundSynthesizer>
