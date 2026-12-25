<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-note-matrix.csd: A Matrix that Shuffles Itself
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 16x16 matrix
gif1      ftgen     100, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif2      ftgen     101, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif3      ftgen     102, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif4      ftgen     103, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif5      ftgen     104, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif6      ftgen     105, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif7      ftgen     106, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif8      ftgen     107, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif9      ftgen     108, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif10     ftgen     109, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif11     ftgen     110, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif12     ftgen     111, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif13     ftgen     112, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif14     ftgen     113, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif15     ftgen     114, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gif16     ftgen     115, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

; notes to be randomly played
giNoteTable1 ftgen     200, 0, 16, -2, 5, 0, 5.07, 6, 0, 6.07, 7, 0, 7.07, 8, 0, 8.07, 0, 9.05, 0, 10
giNoteTable2 ftgen     201, 0, 16, -2, 0, 10, 0, 10, 0, 8, 10, 0, 9, 0, 9, 8, 0, 9, 0, 10

; waveform for output signal
giWave1   ftgen     197, 0, 4096, 10, 1

          instr     1
iNumTables =         16
kIndex, kIncr, kTable, kNoteTable init      0
kShuffle  metro     0.11  ; shuffle notes around every 10 seconds
kTrig     metro     5     ; trig notes every 1/5 of a second
          if(kShuffle==1) then
          event     "i", 2, 0, .1
kTable    random    0, 120
kNoteTable =         (kTable<60 ? 200 : 201)
          elseif(kTrig==1) then
Main_Loop:
k1        tablekt   kIncr, kIndex+100
knote     tablekt   kIndex, kNoteTable
          event     "i", 3, 0, 5, k1, cpspch(knote)
          loop_lt   kIndex, 1, iNumTables, Main_Loop
kIncr     =         (kIncr>15 ? 0 : kIncr+1)
kIndex    =         0
          endif
          endin

; shuffle matrix
          instr     2
iTableSize =         16
kNestedIndex, kMainIndex init      0
Main_Loop:
Nested_Loop:
kval      random    -1, 1
kval      =         (kval<0 ? 1 : 0)
          tablewkt  kval, kNestedIndex, 100+kMainIndex
          loop_lt   kNestedIndex, 1, iTableSize, Nested_Loop
kNestedIndex =         0
          loop_lt   kMainIndex, 1, iTableSize, Main_Loop
kMainIndex =         0
          endin

; instrument producing the output signal
          instr     3
kpan      randi     1, .1, 2
k1        expon     (.4*p4+0.0001), p3, 0.001
a1        oscili    k1/16, p5, giWave1
          outs      (a1*abs(kpan))*3.1, (a1*(1-abs(kpan)))*3.1
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
