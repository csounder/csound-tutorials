<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-farey-modern.csd: Rhythms from Farey Numbers
// Georg Boenn. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 4096, 10, 1)  // sine wave

// GENfarey creates table gidelta.
// The table contains the delta values of Farey Sequence 7 (p5=7).
// They are used as Inter Onset Intervals (IOIs) or event durations.
// If p6 is set to 1 for IOI output then the length of the table (p3=-18) is -(|F_7| - 1)
// Remember that a negative sign is for non-power-of-2 table lengths.
// The negative sign in front of the GEN number prevents post-normalisation of its values.

gdelta@global:i = ftgen(0, 0, -18, "farey", 7, 1)

// Use GENfarey with p6 set to 2 to generate the denominators of fractions of F_7
// this is used in this example as factors to create a series of pitches:
gmult@global:i = ftgen(0, 0, -18, "farey", 7, 2)

// loop and trigger instrument 901 using a Farey Sequence polyrhythm
instr 1
  indx:k init 0
  indx2:k init 0
  ktrigger:k init 0
  time_unit:k init p6
  kstart:k init p4
  loop:k init p5
  initndx:k init 0
  fn_times:k init gdelta
  note:k init 60
  basenote:k init p8
  fundam:i = p7
  ktrigger = seqtime(time_unit, kstart, loop, initndx, fn_times)
  if (ktrigger > 0) then
  kpitch:k = cpspch(fundam)
  mult:k = tab:k(indx2, gmult)
  kpitch = kpitch * mult
  note = basenote + mult
  event "i", 901, 0, 0.4, 0.10, kpitch, kpitch * 0.9, 0.4, 5, 0.75, 0.8, 1.0, 0.15, 0.0, 0.125, 0.125, 0.25, 0.5, 1.0, 0.0, 0.0, 0.0, 0.0, 0.125, 0.25, 0.25, 0.25, note
  indx = indx + 1
  indx = indx % loop
  indx2 = indx2 + 1
  indx2 = indx2 % loop
  endif
endin

// basic 2 Operators FM algorithm
instr 901
  notedur:i = p3
  maxamp:i = p4  // ampdb(p4)
  carrfreq:i = p5
  modfreq:i = p6
  lowndx:i = p7
  ndxdiff:i = p8 - p7
  note:k = p27
  ampenv:a = linseg:a(p9, p14 * p3, p10, p15 * p3, p11, p16 * p3, p12, p17 * p3, p13)
  devenv:a = linseg:a(p18, p23 * p3, p19, p24 * p3, p20, p25 * p3, p21, p26 * p3, p22)
  modosc:a = oscili:a((lowndx + ndxdiff * devenv) * modfreq, modfreq, 10)
  carosc:a = oscili:a(maxamp * ampenv, carrfreq + modosc, 10)
  outs carosc, carosc
endin
</CsInstruments>
<CsScore>
// p4 kstart := index offset into the Farey Sequence
// p5 kloop := end index into Farey Seq.
// p6 timefac := time in seconds for one loop to complete
// p7 fundam := fundamental of the FM instrument
// p8 basenote:= root pitch of the midi voice output
// note that pitch structures of the midi file output are not equivalent to the
// ones used for the FM real-time synthesis.

//  start dur kstart kloop timefac fundam. basenote
i 1 0.0   44  0      18    2       6.05    60
i 1 4     30  0      18    3       7.05    72
i 1 34    12  9      18    3       7.05    72
i 1 10    12  0      18    1.5     8       84
i 1 22    12  0      9     1.5     8       84
i 1 15    16  0      18    1       5       48
i 1 22    20  5      17    1.7     4       36

i 1 46 20 3 11 2.5 7.04 71
i 1 51 9  5 13 2.5 7.06 72

e
</CsScore>
</CsoundSynthesizer>
