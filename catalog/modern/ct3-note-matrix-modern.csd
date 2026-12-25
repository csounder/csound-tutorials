<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-note-matrix-modern.csd: A Matrix that Shuffles Itself
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// 16x16 matrix
gif1@global:i = ftgen(100, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif2@global:i = ftgen(101, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif3@global:i = ftgen(102, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif4@global:i = ftgen(103, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif5@global:i = ftgen(104, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif6@global:i = ftgen(105, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif7@global:i = ftgen(106, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif8@global:i = ftgen(107, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gif9@global:i = ftgen(108, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf10@global:i = ftgen(109, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf11@global:i = ftgen(110, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf12@global:i = ftgen(111, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf13@global:i = ftgen(112, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf14@global:i = ftgen(113, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf15@global:i = ftgen(114, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gf16@global:i = ftgen(115, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

// notes to be randomly played
gNoteTable1@global:i = ftgen(200, 0, 16, -2, 5, 0, 5.07, 6, 0, 6.07, 7, 0, 7.07, 8, 0, 8.07, 0, 9.05, 0, 10)
gNoteTable2@global:i = ftgen(201, 0, 16, -2, 0, 10, 0, 10, 0, 8, 10, 0, 9, 0, 9, 8, 0, 9, 0, 10)

// waveform for output signal
gWave1@global:i = ftgen(197, 0, 4096, 10, 1)

instr 1
  NumTables:i = 16
  Index:k, Incr:k, kTable:k, NoteTable:k init 0
  Shuffle:k = metro(0.11)  // shuffle notes around every 10 seconds
  Trig:k = metro(5)        // trig notes every 1/5 of a second
  if (Shuffle == 1) then
  event "i", 2, 0, 0.1
  kTable = random:k(0, 120)
  NoteTable = (kTable < 60 ? 200 : 201)
  elseif (Trig == 1) then
Main_Loop:
  k1:k = tablekt:k(Incr, Index + 100)
  note:k = tablekt:k(Index, NoteTable)
  event "i", 3, 0, 5, k1, cpspch(note)
  loop_lt Index, 1, NumTables, Main_Loop
  Incr = (Incr > 15 ? 0 : Incr + 1)
  Index = 0
  endif
endin

// shuffle matrix
instr 2
  TableSize:i = 16
  NestedIndex:k, MainIndex:k init 0
Main_Loop:
Nested_Loop:
  val:k = random:k(-1, 1)
  val = (val < 0 ? 1 : 0)
  tablewkt val, NestedIndex, 100 + MainIndex
  loop_lt NestedIndex, 1, TableSize, Nested_Loop
  NestedIndex = 0
  loop_lt MainIndex, 1, TableSize, Main_Loop
  MainIndex = 0
endin

// instrument producing the output signal
instr 3
  kpan:k = randi:k(1, 0.1, 2)
  k1:k = expon:k((0.4 * p4 + 0.0001), p3, 0.001)
  a1:a = oscili:a(k1 / 16, p5, gWave1)
  outs (a1 * abs(kpan)) * 3.1, (a1 * (1 - abs(kpan))) * 3.1
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
