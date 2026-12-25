<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-rhythm-section-modern.csd: Rhythm Section on the Keyboard
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "syTightBD", 0, 4, 1)
Tab2@global:i = ftgen(2, 0, 32768, 1, "syLightSD", 0, 4, 1)
Tab3@global:i = ftgen(3, 0, 32768, 1, "syHHclosed", 0, 4, 1)
Tab4@global:i = ftgen(4, 0, 32768, 1, "syHHopen", 0, 4, 1)
Tab5@global:i = ftgen(5, 0, 32768, 1, "syCrash", 0, 4, 1)
Tab6@global:i = ftgen(6, 0, 32768, 1, "syTom", 0, 4, 1)
Tab7@global:i = ftgen(7, 0, 32768, 1, "syShaker", 0, 4, 1)
Tab8@global:i = ftgen(8, 0, 32768, 1, "syBlock", 0, 4, 1)
Tab9@global:i = ftgen(9, 0, 32768, 1, "syTom", 0, 4, 1)
Tab10@global:i = ftgen(10, 0, 32768, 1, "syTightBD", 0, 4, 1)
Tab11@global:i = ftgen(11, 0, 32768, 1, "syLightSD", 0, 4, 1)
Tab12@global:i = ftgen(12, 0, 32768, 1, "syHammer", 0, 4, 1)
Tab13@global:i = ftgen(13, 0, 32768, 1, "syRideWet", 0, 4, 1)
Tab14@global:i = ftgen(14, 0, 32768, 1, "syRideWet", 0, 4, 1)
Tab110@global:i = ftgen(110, 0, 32768, 1, "syQBass2", 0, 4, 1)
Tab112@global:i = ftgen(112, 0, 32768, 1, "syMuteElGtr", 0, 4, 1)
Tab113@global:i = ftgen(113, 0, 32768, 1, "syHammer", 0, 4, 1)
Tab115@global:i = ftgen(115, 0, 32768, 1, "syJump", 0, 4, 1)
Tab120@global:i = ftgen(120, 0, 32768, 1, "syWoodBass", 0, 4, 1)
Tab121@global:i = ftgen(121, 0, 65536, 1, "syGrand", 0, 4, 1)

gnsr@global:i = 44100
gsize65@global:i = gnsr / 65536
gsize32@global:i = gnsr / 32768
gsize16@global:i = gnsr / 16384
gsize8@global:i = gnsr / 8192
gsize4@global:i = gnsr / 4096

instr 1                            // el. piano
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity

  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.2, 0.01) // gate
  a1:a = oscil:a(10000, (note / 440) * gsize65, 121)

  outall (a1 * ipn * gate) / 32768

  ga1l@global:a = a1 * ipn * gate  // aux out l
  ga1r@global:a = a1 * (1 - ipn) * gate // aux out r

endin

instr 2                            // synth bass
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity
  sem:i = 0.059463094              // 1 semitone = 2^(1/12)
  kpb:k init 0                     // bend of 2 semitones
  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.5, 0.01) // gate
  a1:a = oscil:a(25000, ((note + kpb) / 220) * gsize32, 110)

  outall (a1 * ipn * gate) / 32768

  ga2l@global:a = a1 * ipn * gate  // aux out l
  ga2r@global:a = a1 * (1 - ipn) * gate // aux out r

endin

instr 4                            // muted guitar
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity

  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.4, 0.01) // gate
  a1:a = oscil:a(30000, (note / 220) * gsize32, 112)

  outall (a1 * ipn * gate) / 32768

  ga1l = a1 * ipn * gate           // aux out l
  ga1r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 5                            // wood bass
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity

  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.4, 0.01) // gate
  a1:a = oscil:a(30000, (note / 220) * gsize32, 120)

  outall (a1 * ipn * gate) / 32768

  ga1l = a1 * ipn * gate           // aux out l
  ga1r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 6                            // jump brass
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity

  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.1, 0.01) // gate
  a1:a = oscil:a(8000, (note / 440) * gsize32, 115)

  outall (a1 * ipn * gate) / 32768

  ga1l = a1 * ipn * gate           // aux out l
  ga1r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 8                            // strings
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity
  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.1, 0.01) // gate
  a1:a loscil 30000, (note / 440) * gsize65, 114, 2 / 3, 1, 40002, 64641

  outall (a1 * ipn * gate) / 32768

  ga2l = a1 * ipn * gate           // aux out l
  ga2r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 10                           // synth lead
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity
  sem:i = 0.059463094              // 1 semitone = 2^(1/12)
  kpb:k init 0                     // bend of 2 semitones
  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0.02, 0.02, 0.01) // gate
  peg:k = linseg:k(-sem * note, 0.3, 0, 10, 0)
  a1:a = oscil:a(25000, (note + kpb + peg), 116)

  outall (a1 * ipn * gate) / 32768

  ga2l = a1 * ipn * gate           // aux out l
  ga2r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 15                           // ivan's guitar
  note:i = cpsmidinn(p4)           // get note
  vel:i = p5                       // get velocity
  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  gate:k = linenr:k(vel / 127, 0, 0.7, 0.1) // gate
  a1:a = oscilx(25000, (note / ((4 / 3) * 220)) * gsize32, 119, 1)

  outall (a1 * ipn * gate) / 32768

  ga2l = a1 * ipn * gate           // aux out l
  ga2r = a1 * (1 - ipn) * gate     // aux out r

endin

instr 16
  ivl:i = p5                       // get velocity

  ipn:i = gauss:i(0.5)             // gaussian panning!
  ipn = ipn + 0.5                  // center it!

  mod:i = 0
  lvl:i = 10000
  rel:i = 0.2
  inn:i = p4                       // Find which drum

  if inn == 44 igoto pbd
  if inn == 45 igoto tbd
  if inn == 46 igoto psd
  if inn == 52 igoto lsd
  if inn == 57 igoto hhc
  if inn == 59 igoto hho
  if inn == 61 igoto lcr
  if inn == 62 igoto rdb
  if inn == 63 igoto rde
  if inn == 66 igoto hcr
  if inn == 76 igoto hst
  if inn == 74 igoto mst
  if inn == 72 igoto lst
  if inn == 56 igoto shk
  if inn == 86 igoto lbk
  if inn == 88 igoto hbk
  if inn == 43 igoto htm
  if inn == 42 igoto mtm
  if inn == 41 igoto ltm
  if inn == 40 igoto ftm
  if inn == 92 igoto hmr

  igoto oops

pbd:
  ift:i = 10
  rel = 0.5
  igoto kstuff
tbd:
  ift = 1
  igoto kstuff
psd:
  ift = 11
  rel = 0.4
  igoto kstuff
lsd:
  ift = 2
  igoto kstuff
hhc:
  ift = 3
  lvl = 7000
  igoto kstuff
hho:
  ift = 4
  lvl = 7000
  igoto kstuff
lcr:
  ift = 5
  rel = 0.4
  igoto kstuff
hcr:
  ift = 5
  mod = 0.4
  rel = 0.5
  igoto kstuff
hst:
  ift = 6
  mod = 0
  igoto kstuff
mst:
  ift = 6
  mod = -0.2
  igoto kstuff
lst:
  ift = 6
  mod = -0.4
  igoto kstuff
shk:
  ift = 7
  igoto kstuff
hbk:
  ift = 8
  igoto kstuff
lbk:
  ift = 8
  mod = -0.4
  igoto kstuff
htm:
  ift = 9
  lvl = 7000
  igoto kstuff
mtm:
  ift = 9
  lvl = 7000
  mod = -0.2
  igoto kstuff
ltm:
  ift = 9
  lvl = 7000
  mod = -0.4
  igoto kstuff
ftm:
  ift = 9
  lvl = 7000
  mod = -0.6
  igoto kstuff
rdb:
  ift = 13
  rel = 0.5
  igoto kstuff
rde:
  ift = 14
  rel = 0.5
  lvl = 7000
  igoto kstuff
hmr:
  ift = 12
  igoto kstuff
oops:                              // dummy ftable for wrong note
  ift = 2876

kstuff:

  kgt:k = linenr:k(200 * ivl, 0, rel, 0.01) // gate

  a1:a = oscilx(lvl, gsize32 + mod, ift, 1)

  outall (a1 * ipn) / 32768

  g16l@global:a = a1 * ipn         // aux out l
  g16r@global:a = a1 * (1 - ipn)   // aux out r

endin

instr 99
  ga1l init 0
  ga1r init 0
  ga2l init 0
  ga2r init 0
  g16l init 0
  g16r init 0

  glll@global:a = ga1l + ga2l + g16l
  gllr@global:a = ga1r + ga2r + g16r

  revl:a = reverb(glll / 7, 0.7)
  revr:a = reverb(gllr / 7, 0.8)

  outall revl / 32768
endin
</CsInstruments>
<CsScore>
// lf111 0 65536 1 "SY Dyno E. Pno" 0 4 1
// f114 0 65536 1 "SY Strings" 0 4 1
// f117 0 32768 1 "Ivan's mute" 0 4 1
// f118 0 32768 1 "Ivan's damp" 0 4 1
// f119 0 32768 1 "Ivan's Guitar" 0 4 1

// F210 0 4096 7 0 24 1 2000 1 48 -1 2000 -1 24 0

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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 17.6 0.66 48 100
i 4 18.2 0.66 55 80
i 4 18.8 0.66 60 90
i 4 19.4 0.66 63 85
i 4 20   0.66 67 95
i 4 20.6 0.66 72 110
i 4 21.2 0.66 70 90
i 4 21.8 1.32 67 80
i 4 23   3    48 85
i 4 23   3    60 85
i 4 23   3    63 85
i 4 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 5 26.4 0.66 48 100
i 5 27   0.66 55 80
i 5 27.6 0.66 60 90
i 5 28.2 0.66 63 85
i 5 28.8 0.66 67 95
i 5 29.4 0.66 72 110
i 5 30   0.66 70 90
i 5 30.6 1.32 67 80
i 5 31.8 3    48 85
i 5 31.8 3    60 85
i 5 31.8 3    63 85
i 5 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
