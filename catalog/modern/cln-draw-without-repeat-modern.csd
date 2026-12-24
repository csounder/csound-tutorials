<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-draw-without-repeat-modern.csd: Drawing Notes without Repeats
// Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gNoteLen@global:i = 32                              // note: always ends on last gilen value
gNoteList@global:i = ftgen(1, 0, gNoteLen + 1, -2, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 42, 41)
gNoteTmp@global:i = ftgen(2, 0, gNoteLen + 1, -2, 0) // empty table
gNoteMax@global:k init gNoteLen

gDurLen@global:i = 8
gDurList@global:i = ftgen(3, 0, gDurLen + 1, -2, 2, 5, 8, 13, 2, 4, 7, 11)
gDurTmp@global:i = ftgen(4, 0, gDurLen + 1, -2, 0)  // empty table
gDurMax@global:k init gDurLen

seed 0                                              // each time different (but always lands on last value?)

instr 1

  DurTrig:k = metro(2)
  DurRnd:k = random:k(0, gDurMax)

  if (DurTrig == 1) then
  DurVal:k = table:k(abs(DurRnd), gDurList)
  tablew 0, abs(DurRnd), gDurList
  DurRead:k = 0
  DurWrite:k = 0
start:
  DurNew:k = table:k(DurRead, gDurList)
  if (DurNew != 0) then
  tablew DurNew, DurWrite, gDurTmp
  DurWrite = DurWrite + 1
  endif
  DurRead = DurRead + 1
  if (DurRead <= gDurLen) kgoto start
  tablecopy gDurList, gDurTmp                       // fill with zeroes
  gDurMax = gDurMax - 1
  endif

  NoteTrig:k = metro(DurVal)
  NoteRnd:k = random:k(0, gNoteMax)

  if (NoteTrig == 1) then
  NoteVal:k = table:k(abs(NoteRnd), gNoteList)
  tablew 0, abs(NoteRnd), gNoteList
  NoteRead:k = 0
  NoteWrite:k = 0
start:
  NoteNew:k = table:k(NoteRead, gNoteList)
  if (NoteNew != 0) then
  tablew NoteNew, NoteWrite, gNoteTmp
  NoteWrite = NoteWrite + 1
  endif
  NoteRead = NoteRead + 1
  if (NoteRead <= gNoteLen) kgoto start
  tablecopy gNoteList, gNoteTmp                     // fill with zeroes
  gNoteMax = gNoteMax - 1
  endif

  printks2 "note %f\n", NoteVal

  sig:a = vco2(0.5, cpsmidinn(NoteVal))             // version with 0's to produces k-rate clicks
  sig = vco2(0.5, 79 + cpsmidinn(NoteVal))

  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
