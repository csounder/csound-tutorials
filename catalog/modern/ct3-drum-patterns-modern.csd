<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-drum-patterns-modern.csd: Drum Patterns Written as Text
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)  // Triangle
Tab3@global:i = ftgen(3, 0, 8192, -7, -1, 8192, 1)  // Saw up
Tab5@global:i = ftgen(5, 0, 8192, -7, 1, 200, 1, 0, -1, 7912, -1)
Tab100@global:i = ftgen(100, 0, 8, -2, 4.02, 3, 32, 2, 0.2, 0.45)

// Macros, Instrument Numbers

// dseq drum pattern event generator
instr 1
  spb:i = p3                 // Seconds per beat. Set to 1 in score.
  iinstr:i = p4              // The instrument to generate events for
  thru1:i = p5               // Generic parameter passed to iinstr
  thru2:i = p6               // Generic parameter passed to iinstr
  thru3:i = p7               // Generic parameter passed to iinstr
  thru4:i = p8               // Generic parameter passed to iinstr
  thru5:i = p9               // Generic parameter passed to iinstr
  Spattern:S = strget(p10)   // Morse code to parse
  length:i = strlen(Spattern) // Length of the pattern.
  Sindex:i = 0               // Points to the current string index.
  time:i = 0                 // Position in time, relative to the pattern.
  resolution:i = 1 / 16 * 4  // Defaults to a sixteenth note.

  Spattern = strlower(Spattern) // Converts all letters to lower case.

begin:
  Schar:S = strsub(Spattern, Sindex, Sindex + 1)

  compare:i = strcmp(Schar, ".")
  if (compare == 0) igoto stringdot

  compare = strcmp(Schar, " ")
  if (compare == 0) igoto stringspace

  c_0:i = strchar("0")
  c_9:i = strchar("9")
  c_a:i = strchar("a")
  c_f:i = strchar("f")
  c_x:i = strchar(Schar)
  if ((c_x >= c_0 && c_x <= c_9) || (c_x >= c_a && c_x <= c_f)) igoto stringx

  compare = strcmp(Schar, "r")
  if (compare == 0) igoto stringr

  igoto advanceSindex

stringdot:
  time = time + resolution

  igoto advanceSindex

stringspace:
  igoto advanceSindex

stringx:
  Svalue:S = strcpy("0x0")
  Svalue = strcat(Svalue, Schar)
  value:i = strtol(Svalue)

  // Schedule i-event
  schedule iinstr, time * spb, 0.00001, spb, resolution, value, thru1, thru2, thru3, thru4, thru5

  time = time + resolution
  igoto advanceSindex

stringr:
  Ssub_r:S = strcpy("")

get_r:
  Sindex = Sindex + 1
  Schar = strsub(Spattern, Sindex, Sindex + 1)

  compare = strcmp(Schar, " ")
  if (compare == 0) igoto continue_r

  compare = strcmp(Schar, "t")
  if (compare == 0) igoto continue_t

  compare = strcmp(Schar, "d")
  if (compare == 0) igoto continue_d

  Ssub_r = strcat(Ssub_r, Schar)

  igoto get_r

continue_r:
  value = strtol(Ssub_r)
  resolution = 1 / value * 4

  igoto advanceSindex

continue_t:
  value = strtol(Ssub_r)
  resolution = 1 / value * 2 / 3 * 4

  igoto advanceSindex

continue_d:
  Ssub_d:S = strcpy("")

get_d:
  Sindex = Sindex + 1
  Schar = strsub(Spattern, Sindex, Sindex + 1)

  compare = strcmp(Schar, " ")
  if (compare == 0) igoto continue_d2

  Ssub_d = strcat(Ssub_d, Schar)

  igoto get_d

continue_d2:
  value = strtol(Ssub_r)
  value2:i = strtol(Ssub_d)
  resolution = 1 / value / value2 * 4

  igoto advanceSindex

advanceSindex:
  Sindex = Sindex + 1
  if (Sindex < length) igoto begin
endin

instr 2
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6
  iamp:i = p7 * (value / 15) * 0dbfs
  freq:i = p8
  freqr:i = p9 * freq
  decay:i = p10
  trans:i = p11 * 0.25       // Range 0 - 1

  // Extend time of instrument
  xtratim decay - dur

  // Envelopes
  apitch:a = expon:a(freq, decay, freqr)
  aamp:a = line:a(iamp, decay, 0)

  // Sine Oscillator w/ initial click transient
  a1:a = poscil:a(aamp, apitch, 1, trans)

  // Output Audio
  outs a1 * 0.87, a1 * 0.87
endin

instr 3
  dur:i = p3                 // Duration. Should be a very low value, i.e. 0.0001
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7 * (value / 15) * 0dbfs * 0.5
  null = p8
  null = p9
  null = p10
  null = p11

  fixedDur:i = 0.35

  // Extend time of instrument
  xtratim fixedDur - dur

  env1:k = expseg:k(900, 0.01, 50, fixedDur - 0.01, 44)
  sig1:a = oscil3:a(1, env1, 1)
  env2:k = line:k(1, fixedDur, 0)
  sig1 = sig1 * env2
  sig2:a = gauss:a(1)
  env5:k = expseg:k(800, 0.1, 50, fixedDur - 0.1, 44)
  sig2 = tone(sig2, env5)
  mix:a = sig1 + sig2
  env5 = expseg:k(500, 0.05, 60, fixedDur - 0.05, 44)
  mix = rezzy(mix, env5, 10)
  env6:k = linseg:k(55, fixedDur, 44)
  osc:a = oscil3:a(1, env6, 1)
  env4:k = expon:k(2, fixedDur, 1)
  env4 = env4 - 1
  mix = (mix * 0.8 + osc * 1.2) * env4 * amp
  outs mix * 0.87, mix * 0.87
endin

instr 4
  dur:i = p3                 // Duration. Should be a very low value, i.e. 0.0001
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * 0.5 * value * 0dbfs
  null = p8
  null = p9
  null = p10
  null = p11
  // Extend time of instrument
  xtratim 1 - dur
  dur = 1
  tri:a = oscil3:a(1, 111 + value * 5, 2)
  areal:a, aimag:a hilbert tri
  fshift:i = 175
  asin:a = oscil3:a(1, fshift, 1)
  acos:a = oscil3:a(1, fshift, 1, 0.25)
  mod1:a = areal * acos
  mod2:a = aimag * asin
  shift1:a = (mod1 + mod2) * 0.7
  fshift2:i = 224
  asin = oscil3:a(1, fshift2, 1)
  acos = oscil3:a(1, fshift2, 1, 0.25)
  mod1 = areal * acos
  mod2 = aimag * asin
  shift2:a = (mod1 + mod2) * 0.7
  env1:k = linseg:k(1, 0.15, 0, dur - 0.15, 0)
  shiftmix:a = (shift1 + shift2) * env1
  osc1:a = oscil3:a(1, 180, 1)
  osc2:a = oscil3:a(1, 330, 1)
  env2:k = linseg:k(1, 0.08, 0, dur - 0.08, 0)
  oscmix:a = (osc1 + osc2) * env2
  anoise:a = gauss:a(1)
  anoise = butterhp(anoise, 2000)
  anoise = butterlp(anoise, 3000 + value * 3000)
  anoise = butterbr(anoise, 4000, 200)
  env3:k = expseg:k(2, 0.15, 1, dur - 0.15, 1)
  anoise = anoise * (env3 - 1)
  mix:a = oscmix + shiftmix + anoise * 4
  mix = mix * amp
  outs mix * 0.87, mix * 0.87
endin

instr 5
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  decay:i = p8
  null = p9
  null = p10
  null = p11

  // Extend time of instrument
  // idecay = 0.07
  xtratim decay - dur
  dur = decay

  freq:i = 125 + (2 * value)
  a1:a = oscil:a(1, freq * 1, 5)
  a2:a = oscil:a(1, freq * 2.333, 5)
  a3:a = oscil:a(1, freq * 3.578, 5)
  a4:a = oscil:a(1, freq * 5.123, 5)
  a5:a = oscil:a(1, freq * 7.632, 5)
  a6:a = oscil:a(1, freq * 9.843, 5)
  mix1:a = a1 + a2 + a5
  mix2:a = a3 + a4 + a6

  decay1:i = 0.08 + (0.03 * (1 - value))
  env1:k = expseg:k(2, 0.01, 2, 0, 1.6, decay1, 1, dur - decay1 - 0.01, 1)
  env1 = env1 - 1
  mix1 = mix1 * env1
  mix2 = mix2 * env1

  decay2:i = 0.11 + 0.05 * value
  env2:k = linseg:k(1, decay2, 0, dur - decay2, 0)
  anoise:a = gauss:a(1)

  mix1 = (anoise * env2) + mix1 * 0.5
  mix1 = butterhp(mix1, 7000)
  mix1 = butterlp(mix1, 9000 + value * 3000)

  mix2 = (anoise * env2) + mix2 * 0.5
  mix2 = butterhp(mix2, 7000)
  mix2 = butterlp(mix2, 9000 + value * 3000)
  mix1 = mix1 * amp
  mix2 = mix2 * amp
  outs mix1 * 0.87, mix2 * 0.87
endin

instr 6
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  sus:i = p8
  ipan:i = p9
  null = p10
  null = p11

  xtratim sus - dur
  noise1:a = gauss:a(amp)
  noise2:a = gauss:a(amp)
  outs (noise1 * sqrt(1 - ipan)) * 0.87, (noise2 * sqrt(ipan)) * 0.87
endin

instr 7
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  freq:i = p8
  freqr:i = p9 * freq
  time:i = p10
  ipan:i = p11

  xtratim time - dur

  gate:i = 0.002
  kenv:k = linseg:k(0.333, gate, 0.333, 0, 0, time - gate, 0)
  noise1:a = gauss:a(kenv)
  noise2:a = gauss:a(kenv)
  env2:k = expon:k(freq, time, freqr)
  osc:a = vco2(1, env2, 12)
  aenv:a = expon:a(amp + 1, time, 1)
  aenv = aenv - 1
  sig1:a = (osc + noise1) * aenv
  sig2:a = (osc + noise2) * aenv

  outs (sig1 * sqrt(1 - ipan)) * 0.87, (sig2 * sqrt(ipan)) * 0.87

endin

instr 8
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  time:i = p8
  snap:i = p9
  ipan:i = p10
  null = p11

  xtratim time - dur

  anoise:a = randh:a(1, 15125)
  anoise = limit:a(anoise, -1, 1)

  lpf:a = butterlp(anoise, 4000)

  hpf:a = butterhp(lpf, 2000)

  env:a = expon:a(2, time, 1)
  lpf = lpf * (env - 1)
  hpf = hpf * (env - 1)
  mix:a = (lpf + hpf) * amp * 0.5

  snap = (snap < 1 ? 1 : snap)
  gate:a = linseg:a(snap, 0.01, snap, 0, 1, time - 0.01, 1)
  mix = mix * gate / snap

  outs (mix * sqrt(1 - ipan)) * 0.87, (mix * sqrt(ipan)) * 0.87
endin

instr 10
  dur:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  time:i = p8                // 0.8 is good
  punch:i = p9               // 0.3 - 0.6 is good
  tune:i = p10
  subtune:i = p11

  punch = (punch < 0.11 ? 0.11 : punch) // ensure ipunch is not less than 0.11
  time = (time < punch ? punch : time) // ensure itime is not less than ipunch

  xtratim time - dur

  // Transient
  anoise:a = randh:a(1, 1000)

  transtime:i = 0.008
  env:a = linseg:a(1, transtime, 1, 0, 0, time - transtime, 0)
  anoise = anoise * env * 0.025

  // Punch
  env3:a = linseg:a(1, punch * 0.25, 0.5, punch * 0.75, 0, time - punch, 0)
  oscil2:a = oscils(1, tune, 0)
  oscil2 = oscil2 * env3

  // Sub-tone
  fadein:i = 0.1
  env2:a = linseg:a(0, fadein, 1, time - fadein, 0)
  aoscil:a = oscils(1, subtune, 0)
  aoscil = aoscil * env2

  mix:a = (anoise + aoscil * 0.5 + oscil2) * amp
  outs mix * 0.87, mix * 0.87
endin

instr 11
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  itable:i = p8
  null = p9
  null = p10
  null = p11

  pch:i = table:i(0, itable)
  pch = cpspch(pch)
  pchr:i = table:i(1, itable)
  pchr = pchr * pch
  ndxstart:i = table:i(2, itable)
  ndxend:i = table:i(3, itable)
  time:i = table:i(4, itable)
  ipan:i = table:i(5, itable)

  xtratim time - dur

  env:a = line:a(pchr, time, pch)
  env2:a = expon:a(ndxstart, time, ndxend)
  mod:a = oscil:a(env2, env, 1)
  car:a = oscil:a(1, mod * pch, 1)
  gate:a = linseg:a(1, time - 0.01, 1, 0.01, 0)

  mix:a = car * amp * gate
  outs (mix * sqrt(1 - ipan)) * 0.87, (mix * sqrt(ipan)) * 0.87
endin

instr 12
  dur:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  pchr:i = p8
  tight:i = p9
  snap:i = p10
  ipan:i = p11

  snap = (snap < 1 ? 1 : snap)

  id1:i = (0.0065 + rnd(0.003)) * tight
  id2:i = (0.0085 + rnd(0.003)) * tight
  id3:i = (0.0095 + rnd(0.003)) * tight

  time:i = 0.155 + id3
  xtratim time - dur

  anoise:a = noise(1, 0)

  freq:i = (2000 * pchr) * (2^(rnd(1) / 12))
  res:i = freq * 0.3
  abp:a = butbp(anoise, freq, res)

  env:a = linseg:a(0, 0.001, 1, 0.032, 1, 0.308, 0, time - 0.032 - 0.308, 0)
  alp:a = moogvcf(abp, freq * (1 + value * 2.5) * env, 0)

  env = linseg:a(0, 0.001, snap, 0.002, snap, 0.002, 1, 0.15, 0, time - 0.155, 0)
  env = env / snap

  alp = alp * env

  adelay1:a = delay(env, id1)
  delay2:a = delay(env * -1, id1 + id2)
  delay3:a = delay(env, id1 + id2 + id3)

  mix:a = alp * env + alp * adelay1 + alp * delay2 + alp * delay3
  mix = mix * amp * 2
  outs (mix * sqrt(1 - ipan)) * 0.87, (mix * sqrt(ipan)) * 0.87
endin

instr 13
  dur:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6
  amp:i = p7 * 0dbfs
  basepch:i = p8
  null:i = p9
  null = p10
  null = p11

  pch:i = cpspch(basepch + (0.01 * value))
  time:i = res * spb + 0.25 * spb
  xtratim time - dur
  att:i = 0.005
  sus:i = 0.0003
  dec:i = 0.05
  rel:i = time - (att + sus + dec)
  env:a = linseg:a(0, att, 1, sus, 1, dec, 0.6, rel, 0)

  wave:i = 2
  sig:a = vco2(amp, pch, wave, 0.01)
  sig2:a = vco2(amp, pch * 1.01, wave, 0.1)
  sig3:a = vco2(amp, pch * 0.5, wave, 0.3)

  gate:a = linseg:a(1, time - 0.001, 1, 0.001, 0)
  sig = (sig + sig2 + sig3)
  sig = moogladder(sig, pch * 6, 0.6)
  sig = sig * env * gate
  ipan:i = rnd(1)
  outs (sig * sqrt(1 - ipan)) * 0.87, (sig * sqrt(ipan)) * 0.87
endin

instr 14
  dur:i = p3                 // Initial duration of i-event. Typically one k-frame.
  spb:i = p4                 // Seconds per beat
  res:i = p5                 // The resolution of the beat. One beat = 1
  value:i = p6               // Numeric value from dseq string. 0 - 15
  thru1:i = p7               // Generic pass-thru paramter 1
  thru2:i = p8               // Generic pass-thru paramter 2
  thru3:i = p9               // Generic pass-thru paramter 3
  thru4:i = p10              // Generic pass-thru paramter 4
  thru5:i = p11              // Generic pass-thru paramter 5
  time:i = 1                 // Actual duration is one second
  xtratim time - dur         // Extend time of current i-event to one second

  // Insert Synthesis Engine Here

endin
</CsInstruments>
<CsScore>
// Tables

// Macros

// Tempo

t 0 90

// dseq pattern event generator

// Classic Rock Beat

i 1 0 1 5 0.5 0.07 0 0 0 "f.f.  f.f.  f.f.  f.f."
i 1 0 1 4 0.5 0    0 0 0 "....  f...  ....  f..."
i 1 0 1 3 0.5 0    0 0 0 "f...  ....  f.f.  ...."

// Classic Rock Beat with upper case letters

i 1 4 1 5 0.5 0.07 0 0 0 "F.F.  F.F.  F.F.  F.F."
i 1 4 1 4 0.5 0    0 0 0 "....  F...  ....  F..."
i 1 4 1 3 0.5 0    0 0 0 "F...  ....  F.F.  ...."

// Classic rock beat with dynamics

i 1 8 1 5 0.5 0.07 0 0 0 "c.6.  a.6.  c.6.  a.6."
i 1 8 1 4 0.5 0    0 0 0 "....  8...  ....  8..a"
i 1 8 1 3 0.5 0    0 0 0 "8...  ....  c.a.  ...."

i 1 12 1 5 0.5 0.07 0 0 0 "r8 c6a6     c6      a   6 "
i 1 12 1 4 0.5 0    0 0 0 "r4 . 8      .   r16 8.  .a"
i 1 12 1 3 0.5 0    0 0 0 "r4 8 .   r8 a8      .   . "

i 1 16 1 5 0.5 0.07 0 0 0 "r8t f88   a88   f88   a88 "
i 1 16 1 4 0.5 0    0 0 0 "    ....  c...  ....  c..."
i 1 16 1 3 0.5 0    0 0 0 "    f...  ....  f...  ...."

i 1 20 1 5 0.5 0.07 0 0 0 "r4d3 f88   a88   f88   a88 "
i 1 20 1 4 0.5 0    0 0 0 "     ....  c...  ....  c..."
i 1 20 1 3 0.5 0    0 0 0 "     f...  ....  f...  ...."

i 1 24 1 5 0.5 0.07 0 0 0 "r4d4 aaaa r4d5 aaaaa r4d6 aaaaaa r4d7 aaaaaaa"
i 1 24 1 4 0.5 0    0 0 0 "     ....      f...       ....        f...   "
i 1 24 1 3 0.5 0    0 0 0 "     f...      ....       f..f        ....   "

// New Section
s

// Tempo

t 0 135

// Something else

i 1 0 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 0 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 0 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 0 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 8 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 8 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 8 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 8 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 16 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 16 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 16 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 16 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 24 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 24 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 24 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 24 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 32 1 13 0.3   5.07 0   0   0  "r1 0"
i 1 32 1 10 0.125 2    0.3 100 50 "   f"

e 40
</CsScore>
</CsoundSynthesizer>
