<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-dseq-first-modern.csd: A Drum Machine You Can Read
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)
Tab3@global:i = ftgen(3, 0, 8192, -7, -1, 8192, 1)
Tab5@global:i = ftgen(5, 0, 8192, -7, 1, 200, 1, 0, -1, 7912, -1)

// Instrument Definitions

// dseq drum pattern event generator
instr 1
  itempo:i = p3                // You should set p3 to 1 in the score.
  iinstr:i = p4                // The instrument to generate events for.
  Spattern:S = strget(p5)      // A drum pattern string.
  length:i = strlen(Spattern)  // Length of the pattern.
  Sindex:i = 0                 // Points to the current string index.
  time:i = 0                   // Position in time, relative to the pattern.
  resolution:i = 1 / 16 * 4    // Defaults to a sixteenth note.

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
  value = value / 15
  schedule iinstr, time * itempo, 1, value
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

// Kick Drum
instr 2
  dur:i = p3
  amp:i = p4
  env1:k = expseg:k(900, 0.01, 50, dur - 0.01, 20)
  sig1:a = oscil3:a(1, env1, 1)
  env2:k = line:k(1, dur, 0)
  sig1 = sig1 * env2
  sig2:a = gauss:a(1)
  env5:k = expseg:k(800, 0.1, 50, dur - 0.1, 20)
  sig2 = tone(sig2, env5)
  mix:a = sig1 + sig2
  env5 = expseg:k(500, 0.05, 60, dur - 0.05, 20)
  mix = rezzy(mix, env5, 10)
  env6:k = linseg:k(50, dur, 20)
  osc:a = oscil3:a(1, env6, 1)
  env4:k = expseg:k(2, 0.15, 1, dur - 0.15, 1)
  env4 = env4 - 1
  mix = (mix * 0.8 + osc * 1.2) * env4 * amp
  outall mix * 0.253 * amp
endin

// Snare Drum
instr 3
  dur:i = p3
  dynamic:i = p4
  tri:a = oscil3:a(1, 111 + dynamic * 5, 2)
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
  anoise = butterlp(anoise, 3000 + dynamic * 3000)
  anoise = butterbr(anoise, 4000, 200)
  env3:k = expseg:k(2, 0.15, 1, dur - 0.15, 1)
  anoise = anoise * (env3 - 1)
  mix:a = oscmix + shiftmix + anoise * 4
  outall mix * 0.253 * dynamic
endin

// Hihat
instr 4
  dur:i = p3
  dynamic:i = p4
  freq:i = 125 + (2 * dynamic)
  a1:a = oscil:a(1, freq * 1, 5)
  a2:a = oscil:a(1, freq * 2.333, 5)
  a3:a = oscil:a(1, freq * 3.578, 5)
  a4:a = oscil:a(1, freq * 5.123, 5)
  a5:a = oscil:a(1, freq * 7.632, 5)
  a6:a = oscil:a(1, freq * 9.843, 5)
  mix:a = a1 + a2 + a3 + a4 + a5 + a6
  decay1:i = 0.08 + (0.03 * (1 - dynamic))
  env1:k = expseg:k(1, 0.01, 2, decay1, 1, dur - decay1 - 0.01, 1)
  env1 = env1 - 1
  mix = mix * env1
  decay2:i = 0.11 + 0.05 * dynamic
  env2:k = linseg:k(1, decay2, 0, dur - decay2, 0)
  anoise:a = gauss:a(1)
  mix = (anoise * env2) + mix * 0.5
  mix = butterhp(mix, 7000)
  mix = butterlp(mix, 9000 + dynamic * 3000)
  outall mix * 0.253 * dynamic
endin
</CsInstruments>
<CsScore>
// Instrument Definitions

// f-tables

// Set Tempo

t 0 90

// dseq pattern event generator

// Classic Rock Beat

i 1 0 1 4 "f.f.  f.f.  f.f.  f.f."
i 1 0 1 3 "....  f...  ....  f..."
i 1 0 1 2 "f...  ....  f.f.  ...."

// Classic Rock Beat with upper case letters

i 1 4 1 4 "F.F.  F.F.  F.F.  F.F."
i 1 4 1 3 "....  F...  ....  F..."
i 1 4 1 2 "F...  ....  F.F.  ...."

// Classic rock beat with dynamics

i 1 8 1 4 "c.6.  a.6.  c.6.  a.6."
i 1 8 1 3 "....  8...  ....  8..a"
i 1 8 1 2 "8...  ....  c.a.  ...."

i 1 12 1 4 "r8 c6a6     c6      a   6 "
i 1 12 1 3 "r4 . 8      .   r16 8.  .a"
i 1 12 1 2 "r4 8 .   r8 a8      .   . "

i 1 16 1 4 "r8t f88   a88   f88   a88 "
i 1 16 1 3 "    ....  c...  ....  c..."
i 1 16 1 2 "    f...  ....  f...  ...."

i 1 20 1 4 "r4d3 f88   a88   f88   a88 "
i 1 20 1 3 "     ....  c...  ....  c..."
i 1 20 1 2 "     f...  ....  f...  ...."

i 1 24 1 4 "r4d4 aaaa r4d5 aaaaa r4d6 aaaaaa r4d7 aaaaaaa"
i 1 24 1 3 "     ....      f...       ....        f...   "
i 1 24 1 2 "     f...      ....       f..f        ....   "

// Dirt + H2O

i 1 28 1 4 "a...  a...  a...  a..."
i 1 28 1 3 "....  c...  ..c.  ...."
i 1 28 1 2 "f.f.  ..f.  f...  ...."

i 1 32 1 4 "a...  a...  a...  a..."
i 1 32 1 3 "....  c...  ..c.  ...."
i 1 32 1 2 "f.f.  ..f.  f...  ...."

e 36
</CsScore>
</CsoundSynthesizer>
