<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-draw-without-repeat.csd: Drawing Notes without Repeats
; Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giNoteLen =         32                        ; note: always ends on last gilen value
giNoteList ftgen     1, 0, giNoteLen+1, -2, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 43, 44, 45, 46, 47, 48, \
                      49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 42, 41
giNoteTmp ftgen     2, 0, giNoteLen+1, -2, 0  ; empty table
gkNoteMax init      giNoteLen

giDurLen  =         8
giDurList ftgen     3, 0, giDurLen+1, -2, 2, 5, 8, 13, 2, 4, 7, 11
giDurTmp  ftgen     4, 0, giDurLen+1, -2, 0   ; empty table
gkDurMax  init      giDurLen

          seed      0                         ; each time different (but always lands on last value?)

          instr     1

kDurTrig  metro     2
kDurRnd   random    0, gkDurMax

          if (kDurTrig == 1) then
kDurVal   table     abs(kDurRnd), giDurList
          tablew    0, abs(kDurRnd), giDurList
kDurRead  =         0
kDurWrite =         0
start:
kDurNew   table     kDurRead, giDurList
          if (kDurNew != 0) then
          tablew    kDurNew, kDurWrite, giDurTmp
kDurWrite =         kDurWrite + 1
          endif
kDurRead  =         kDurRead + 1
          if (kDurRead <= giDurLen) kgoto start
          tablecopy giDurList, giDurTmp       ; fill with zeroes
gkDurMax  =         gkDurMax - 1
          endif

kNoteTrig metro     kDurVal
kNoteRnd  random    0, gkNoteMax

          if (kNoteTrig == 1) then
kNoteVal  table     abs(kNoteRnd), giNoteList
          tablew    0, abs(kNoteRnd), giNoteList
kNoteRead =         0
kNoteWrite =         0
start:
kNoteNew  table     kNoteRead, giNoteList
          if (kNoteNew != 0) then
          tablew    kNoteNew, kNoteWrite, giNoteTmp
kNoteWrite =         kNoteWrite + 1
          endif
kNoteRead =         kNoteRead + 1
          if (kNoteRead <= giNoteLen) kgoto start
          tablecopy giNoteList, giNoteTmp     ; fill with zeroes
gkNoteMax =         gkNoteMax - 1
          endif

          printks2  "note %f\n", kNoteVal

asig      vco2      .5, cpsmidinn(kNoteVal)   ; version with 0's to produces k-rate clicks
asig      vco2      .5, 79+cpsmidinn(kNoteVal)

          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
