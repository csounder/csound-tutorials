<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-tr-808-pattern.csd: TR-808
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

gisine    ftgen     0, 0, 1024, 10, 1                       ; A SINE WAVE
gicos     ftgen     0, 0, 65536, 9, 1, 1, 90                ; A COSINE WAVE
gkoff     init      0
; 1, 2, 3, 4, 5, 6, 7, 8, 9,10,11,12,13,14,15,16
giOn1     ftgen     0, 0, 16, 2, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0 ; BD
giOn2     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0 ; SN
giOn3     ftgen     0, 0, 16, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0 ; HHO
giOn4     ftgen     0, 0, 16, 2, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1 ; HHCl
giOn5     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Hi Tom
giOn6     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Mid Tom
giOn7     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0 ; Lo Tom
giOn8     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0 ; Cym
giOn9     ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Rimshot
giOn10    ftgen     0, 0, 16, 2, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0 ; Claves
giOn11    ftgen     0, 0, 16, 2, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1 ; Cowbell
giOn12    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0 ; Clap
giOn13    ftgen     0, 0, 16, 2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0 ; Maraca
giOn14    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0 ; Hi Conga
giOn15    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0 ; Mid Conga
giOn16    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1 ; Lo Conga
giAcc1    ftgen     0, 0, 16, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; BD
giAcc2    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; SN
giAcc3    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; HHO
giAcc4    ftgen     0, 0, 16, 2, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 ; HHCl
giAcc5    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Hi Tom
giAcc6    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Mid Tom
giAcc7    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0 ; Lo Tom
giAcc8    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 ; Cym
giAcc9    ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Rimshot
giAcc10   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Claves
giAcc11   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Cowbell
giAcc12   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; Clap
giAcc13   ftgen     0, 0, 16, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0 ; Maraca
giAcc14   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 ; Hi Conga
giAcc15   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0 ; Mid Conga
giAcc16   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0 ; Lo Conga
giblank   ftgen     0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; blank

          instr     1                                       ; READ IN WIDGETS, SCAN MIDI NOTES PLAYED AND RELAY TO DRUM SOUNDS
gkPlay    init      0                                       ; Play
gkStop    init      1                                       ; Stop
          if trigger(gkPlay,0.5,0)==1 then
gkOnOff   =         1
          elseif trigger(gkStop,0.5,0)==1 then
gkOnOff   =         0
          endif

; READ IN WIDGETS
gklevel1  init      1                                       ; Bass drum: Level, 0 to 2
gklevel2  init      1                                       ; Snare: Level, 0 to 2
gklevel3  init      1                                       ; Open hi-hat: Level, 0 to 2
gklevel4  init      1                                       ; Closed hi-hat: Level, 0 to 2
gklevel5  init      1                                       ; High tom: Level, 0 to 2
gklevel6  init      1                                       ; Mid tom: Level, 0 to 2
gklevel7  init      1                                       ; Low tom: Level, 0 to 2
gklevel8  init      1                                       ; Cymbal: Level, 0 to 2
gklevel9  init      1                                       ; Rim shot: Level, 0 to 2
gklevel10 init      1                                       ; Claves: Level, 0 to 2
gklevel11 init      1                                       ; Cowbell: Level, 0 to 2
gklevel12 init      1                                       ; Clap: Level, 0 to 2
gklevel13 init      1                                       ; Maraca: Level, 0 to 2
gklevel14 init      1                                       ; High conga: Level, 0 to 2
gklevel15 init      1                                       ; Mid conga: Level, 0 to 2
gklevel16 init      1                                       ; Low conga: Level, 0 to 2
gktune1   init      0                                       ; Bass drum: Tune, -2 to 2
gktune2   init      0                                       ; Snare: Tune, -2 to 2
gktune3   init      0                                       ; Open hi-hat: Tune, -2 to 2
gktune4   init      0                                       ; Closed hi-hat: Tune, -2 to 2
gktune5   init      0                                       ; High tom: Tune, -2 to 2
gktune6   init      0                                       ; Mid tom: Tune, -2 to 2
gktune7   init      0                                       ; Low tom: Tune, -2 to 2
gktune8   init      0                                       ; Cymbal: Tune, -2 to 2
gktune9   init      0                                       ; Rim shot: Tune, -2 to 2
gktune10  init      0                                       ; Claves: Tune, -2 to 2
gktune11  init      0                                       ; Cowbell: Tune, -2 to 2
gktune12  init      0                                       ; Clap: Tune, -2 to 2
gktune13  init      0                                       ; Maraca: Tune, -2 to 2
gktune14  init      0                                       ; High conga: Tune, -2 to 2
gktune15  init      0                                       ; Mid conga: Tune, -2 to 2
gktune16  init      0                                       ; Low conga: Tune, -2 to 2
gkdur1    init      1                                       ; Bass drum: Decay, 0.25 to 2
gkdur2    init      1                                       ; Snare: Decay, 0.25 to 2
gkdur3    init      1                                       ; Open hi-hat: Decay, 0.25 to 2
gkdur4    init      1                                       ; Closed hi-hat: Decay, 0.25 to 2
gkdur5    init      1                                       ; High tom: Decay, 0.25 to 2
gkdur6    init      1                                       ; Mid tom: Decay, 0.25 to 2
gkdur7    init      1                                       ; Low tom: Decay, 0.25 to 2
gkdur8    init      1                                       ; Cymbal: Decay, 0.25 to 2
gkdur9    init      1                                       ; Rim shot: Decay, 0.25 to 2
gkdur10   init      1                                       ; Claves: Decay, 0.25 to 2
gkdur11   init      1                                       ; Cowbell: Decay, 0.25 to 2
gkdur12   init      1                                       ; Clap: Decay, 0.25 to 2
gkdur13   init      1                                       ; Maraca: Decay, 0.25 to 2
gkdur14   init      1                                       ; High conga: Decay, 0.25 to 2
gkdur15   init      1                                       ; Mid conga: Decay, 0.25 to 2
gkdur16   init      1                                       ; Low conga: Decay, 0.25 to 2
gkpan1    init      0.5                                     ; Bass drum: Pan, 0 to 1
gkpan2    init      0.5                                     ; Snare: Pan, 0 to 1
gkpan3    init      0.5                                     ; Open hi-hat: Pan, 0 to 1
gkpan4    init      0.5                                     ; Closed hi-hat: Pan, 0 to 1
gkpan5    init      0.5                                     ; High tom: Pan, 0 to 1
gkpan6    init      0.5                                     ; Mid tom: Pan, 0 to 1
gkpan7    init      0.5                                     ; Low tom: Pan, 0 to 1
gkpan8    init      0.5                                     ; Cymbal: Pan, 0 to 1
gkpan9    init      0.5                                     ; Rim shot: Pan, 0 to 1
gkpan10   init      0.5                                     ; Claves: Pan, 0 to 1
gkpan11   init      0.5                                     ; Cowbell: Pan, 0 to 1
gkpan12   init      0.5                                     ; Clap: Pan, 0 to 1
gkpan13   init      0.5                                     ; Maraca: Pan, 0 to 1
gkpan14   init      0.5                                     ; High conga: Pan, 0 to 1
gkpan15   init      0.5                                     ; Mid conga: Pan, 0 to 1
gkpan16   init      0.5                                     ; Low conga: Pan, 0 to 1
gksound   init      1                                       ; Sound, 1 to 16: Bass Drum | Snare | Open HH | Cl. HH | Hi Tom | Mid Tom | Lo Tom | Cymbal | Rimshot | Claves | Cowbell | Clap | Maraca | Hi Conga | Mid Conga | Lo Conga
gkOn1     init      1                                       ; Steps: 1
gkOn2     init      0                                       ; Steps: 2
gkOn3     init      0                                       ; Steps: 3
gkOn4     init      1                                       ; Steps: 4
gkOn5     init      1                                       ; Steps: 5
gkOn6     init      0                                       ; Steps: 6
gkOn7     init      0                                       ; Steps: 7
gkOn8     init      0                                       ; Steps: 8
gkOn9     init      1                                       ; Steps: 9
gkOn10    init      0                                       ; Steps: 10
gkOn11    init      0                                       ; Steps: 11
gkOn12    init      1                                       ; Steps: 12
gkOn13    init      0                                       ; Steps: 13
gkOn14    init      1                                       ; Steps: 14
gkOn15    init      0                                       ; Steps: 15
gkOn16    init      0                                       ; Steps: 16
gkAcc1    init      1                                       ; Accents: 1
gkAcc2    init      0                                       ; Accents: 2
gkAcc3    init      0                                       ; Accents: 3
gkAcc4    init      0                                       ; Accents: 4
gkAcc5    init      0                                       ; Accents: 5
gkAcc6    init      0                                       ; Accents: 6
gkAcc7    init      0                                       ; Accents: 7
gkAcc8    init      0                                       ; Accents: 8
gkAcc9    init      0                                       ; Accents: 9
gkAcc10   init      0                                       ; Accents: 10
gkAcc11   init      0                                       ; Accents: 11
gkAcc12   init      0                                       ; Accents: 12
gkAcc13   init      0                                       ; Accents: 13
gkAcc14   init      0                                       ; Accents: 14
gkAcc15   init      0                                       ; Accents: 15
gkAcc16   init      0                                       ; Accents: 16
gkclear   init      0                                       ; Clear
gksave    init      0                                       ; Save
gkload    init      0                                       ; Load
gkpattern init      1                                       ; Pattern, 1 to 16: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16
gkAccLev  init      0.4                                     ; Accent level, 0 to 1
gktempo   init      70                                      ; Tempo, 10 to 500
gkswing   init      0                                       ; Swing, 0 to 0.5
gklevel   init      1                                       ; Level, 0 to 2

kcontrol  init      0                                       ; Local control
          if kcontrol==1 then                               ; host control over start stop and tempo
gktempo   chnget    "HOST_BPM"
gkOnOff   chnget    "IS_PLAYING"
          if changed(gktempo)==1 then
          chnset    gktempo, "tempo"
          endif
          if changed(gkOnOff)==1 then
          chnset    gkOnOff, "OnOff"
          endif
          endif

; START/STOP SEQUENCER
ktrig     changed   gkOnOff                                 ; if Run/Stop button is changed...
          if ktrig==1 then                                  ;
          if gkOnOff==1 then                                ; ...if Run/Stop has been changed to 'Run'...
          event     "i", 3, 0, -1                           ; ...start instr 3 playing a held note
          else                                              ; otherwise...
          event     "i", -3, 0, 0                           ; ...stop instr 3 playing
          endif
          endif

; CLEAR SEQUENCES FOR ALL DRUM SOUNDS
ktrig     changed   gkclear
          if ktrig==1 then
          tablecopy giOn1, giblank                          ; copy blank table over existing sequence for voice 1
          tablecopy giOn2, giblank                          ; repeat for every other voice
          tablecopy giOn3, giblank
          tablecopy giOn4, giblank
          tablecopy giOn5, giblank
          tablecopy giOn6, giblank
          tablecopy giOn7, giblank
          tablecopy giOn8, giblank
          tablecopy giOn9, giblank
          tablecopy giOn10, giblank
          tablecopy giOn11, giblank
          tablecopy giOn12, giblank
          tablecopy giOn13, giblank
          tablecopy giOn14, giblank
          tablecopy giOn15, giblank
          tablecopy giOn16, giblank
          tablecopy giAcc1, giblank
          tablecopy giAcc2, giblank
          tablecopy giAcc3, giblank
          tablecopy giAcc4, giblank
          tablecopy giAcc5, giblank
          tablecopy giAcc6, giblank
          tablecopy giAcc7, giblank
          tablecopy giAcc8, giblank
          tablecopy giAcc9, giblank
          tablecopy giAcc10, giblank
          tablecopy giAcc11, giblank
          tablecopy giAcc12, giblank
          tablecopy giAcc13, giblank
          tablecopy giAcc14, giblank
          tablecopy giAcc15, giblank
          tablecopy giAcc16, giblank
          endif

; STORE SEQUENCE TABLES
ktrig     changed   gksave                                  ; if save button is toggled...
          igoto SKIP
          if ktrig==1 then
          reinit    SAVE_TABLES                             ; begin a reinitialisation pass from label (ftsave operates only at i-time)
          endif
SAVE_TABLES:
SFileName sprintf   "TR-808_pattern.%d.txt", i(gkpattern)   ; create the file name (string variable) that will be used to name the text file that will contain the pattern data
          ftsave    SFileName, 1, giOn1, giOn2, giOn3, giOn4, giOn5, giOn6, giOn7, giOn8, giOn9, giOn10, giOn11, \
                      giOn12, giOn13, giOn14, giOn15, giOn16, giAcc1, giAcc2, giAcc3, giAcc4, giAcc5, giAcc6, giAcc7, \
                      giAcc8, giAcc9, giAcc10, giAcc11, giAcc12, giAcc13, giAcc14, giAcc15, \
                      giAcc16 ; save all tables (on information and accents) to a text file in the pwd
          rireturn
SKIP:

; LOAD SEQUENCE TABLES
ktrig     changed   gkload                                  ; if load button is toggled...
          igoto SKIP2
          if ktrig==1 then
          reinit    LOAD_TABLES                             ; begin a reinitialisation pass from label (ftload operates only at i-time)
          endif
LOAD_TABLES:
SFileName sprintf   "TR-808_pattern.%d.txt", i(gkpattern)   ; create the file name (string variable) that will be the name of the file from which data will be retrieved
          ftload    SFileName, 1, giOn1, giOn2, giOn3, giOn4, giOn5, giOn6, giOn7, giOn8, giOn9, giOn10, giOn11, \
                      giOn12, giOn13, giOn14, giOn15, giOn16, giAcc1, giAcc2, giAcc3, giAcc4, giAcc5, giAcc6, giAcc7, \
                      giAcc8, giAcc9, giAcc10, giAcc11, giAcc12, giAcc13, giAcc14, giAcc15, \
                      giAcc16 ; load all tables (on information and accents) to a text file in the pwd
          rireturn
SKIP2:

; UPDATE SEQUENCE DISPLAY
ktrig     changed   gksound, gkclear, gkload
          if ktrig==1 then

kval      tablekt   1-1, giOn1+gksound-1
          chnset    kval, "On1"
kval      tablekt   1-1, giAcc1+gksound-1
          chnset    kval, "Acc1"
kval      tablekt   2-1, giOn1+gksound-1
          chnset    kval, "On2"
kval      tablekt   2-1, giAcc1+gksound-1
          chnset    kval, "Acc2"
kval      tablekt   3-1, giOn1+gksound-1
          chnset    kval, "On3"
kval      tablekt   3-1, giAcc1+gksound-1
          chnset    kval, "Acc3"
kval      tablekt   4-1, giOn1+gksound-1
          chnset    kval, "On4"
kval      tablekt   4-1, giAcc1+gksound-1
          chnset    kval, "Acc4"
kval      tablekt   5-1, giOn1+gksound-1
          chnset    kval, "On5"
kval      tablekt   5-1, giAcc1+gksound-1
          chnset    kval, "Acc5"
kval      tablekt   6-1, giOn1+gksound-1
          chnset    kval, "On6"
kval      tablekt   6-1, giAcc1+gksound-1
          chnset    kval, "Acc6"
kval      tablekt   7-1, giOn1+gksound-1
          chnset    kval, "On7"
kval      tablekt   7-1, giAcc1+gksound-1
          chnset    kval, "Acc7"
kval      tablekt   8-1, giOn1+gksound-1
          chnset    kval, "On8"
kval      tablekt   8-1, giAcc1+gksound-1
          chnset    kval, "Acc8"
kval      tablekt   9-1, giOn1+gksound-1
          chnset    kval, "On9"
kval      tablekt   9-1, giAcc1+gksound-1
          chnset    kval, "Acc9"
kval      tablekt   10-1, giOn1+gksound-1
          chnset    kval, "On10"
kval      tablekt   10-1, giAcc1+gksound-1
          chnset    kval, "Acc10"
kval      tablekt   11-1, giOn1+gksound-1
          chnset    kval, "On11"
kval      tablekt   11-1, giAcc1+gksound-1
          chnset    kval, "Acc11"
kval      tablekt   12-1, giOn1+gksound-1
          chnset    kval, "On12"
kval      tablekt   12-1, giAcc1+gksound-1
          chnset    kval, "Acc12"
kval      tablekt   13-1, giOn1+gksound-1
          chnset    kval, "On13"
kval      tablekt   13-1, giAcc1+gksound-1
          chnset    kval, "Acc13"
kval      tablekt   14-1, giOn1+gksound-1
          chnset    kval, "On14"
kval      tablekt   14-1, giAcc1+gksound-1
          chnset    kval, "Acc14"
kval      tablekt   15-1, giOn1+gksound-1
          chnset    kval, "On15"
kval      tablekt   15-1, giAcc1+gksound-1
          chnset    kval, "Acc15"
kval      tablekt   16-1, giOn1+gksound-1
          chnset    kval, "On16"
kval      tablekt   16-1, giAcc1+gksound-1
          chnset    kval, "Acc16"
          endif

; UPDATE TABLE IF SEQUENCE BUTTON CHANGED

ktrig     changed   gkOn1
          if ktrig==1 then
          tablewkt  gkOn1, 1-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc1
          if ktrig==1 then
          tablewkt  gkAcc1, 1-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn2
          if ktrig==1 then
          tablewkt  gkOn2, 2-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc2
          if ktrig==1 then
          tablewkt  gkAcc2, 2-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn3
          if ktrig==1 then
          tablewkt  gkOn3, 3-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc3
          if ktrig==1 then
          tablewkt  gkAcc3, 3-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn4
          if ktrig==1 then
          tablewkt  gkOn4, 4-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc4
          if ktrig==1 then
          tablewkt  gkAcc4, 4-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn5
          if ktrig==1 then
          tablewkt  gkOn5, 5-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc5
          if ktrig==1 then
          tablewkt  gkAcc5, 5-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn6
          if ktrig==1 then
          tablewkt  gkOn6, 6-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc6
          if ktrig==1 then
          tablewkt  gkAcc6, 6-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn7
          if ktrig==1 then
          tablewkt  gkOn7, 7-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc7
          if ktrig==1 then
          tablewkt  gkAcc7, 7-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn8
          if ktrig==1 then
          tablewkt  gkOn8, 8-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc8
          if ktrig==1 then
          tablewkt  gkAcc8, 8-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn9
          if ktrig==1 then
          tablewkt  gkOn9, 9-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc9
          if ktrig==1 then
          tablewkt  gkAcc9, 9-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn10
          if ktrig==1 then
          tablewkt  gkOn10, 10-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc10
          if ktrig==1 then
          tablewkt  gkAcc10, 10-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn11
          if ktrig==1 then
          tablewkt  gkOn11, 11-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc11
          if ktrig==1 then
          tablewkt  gkAcc11, 11-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn12
          if ktrig==1 then
          tablewkt  gkOn12, 12-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc12
          if ktrig==1 then
          tablewkt  gkAcc12, 12-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn13
          if ktrig==1 then
          tablewkt  gkOn13, 13-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc13
          if ktrig==1 then
          tablewkt  gkAcc13, 13-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn14
          if ktrig==1 then
          tablewkt  gkOn14, 14-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc14
          if ktrig==1 then
          tablewkt  gkAcc14, 14-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn15
          if ktrig==1 then
          tablewkt  gkOn15, 15-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc15
          if ktrig==1 then
          tablewkt  gkAcc15, 15-1, giAcc1+gksound-1
          endif
ktrig     changed   gkOn16
          if ktrig==1 then
          tablewkt  gkOn16, 16-1, giOn1+gksound-1
          endif
ktrig     changed   gkAcc16
          if ktrig==1 then
          tablewkt  gkAcc16, 16-1, giAcc1+gksound-1
          endif
          endin

          instr     2                                       ; READ MIDI AND TRIGGER NOTES
inum      =         p4                                      ; READ IN MIDI NOTE NUMBER
idb       =         -30+p5*(0-(-30))/127                    ; READ IN MIDI NOTE VELOCITY (WILL BE USED AS A DECIBEL VALUE)
iinstr    wrap      inum, 0, 16                             ; MAP MIDI NOTE NUMBERS (RANGE: 0 - 127) TO DRUM SOUND NUMBER (0 - 15)
          event_i   "i", 101+iinstr, 0, 0.001, ampdbfs(idb) ; CALL THE RELEVANT INSTRUMENT AND SEND AMPLITUDE VALUE AS p4
          endin

          instr     3                                       ; PLAY SEQUENCE
gindx     init      0
ktick     metro     (gktempo*4)/60

; SWING
kSwingBeat init      0
kSwingTime =         (kSwingBeat==1?(60*gkswing)/(gktempo*4) : 0)
          if ktick==1 then
kSwingBeat =         abs(kSwingBeat-1)                      ; FLIP BETWEEN ZERO AND 1
          endif

          schedkwhen ktick, 0, 0, 4, kSwingTime, 0.001
          endin

          instr     4                                       ; TEST FOR NOTE ON SEQUENCE STEP

iOnOff1   table     gindx, giOn1
          if iOnOff1==1 then
iAcc      table     gindx, giAcc1
          event_i   "i", 100+1, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff2   table     gindx, giOn2
          if iOnOff2==1 then
iAcc      table     gindx, giAcc2
          event_i   "i", 100+2, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff3   table     gindx, giOn3
          if iOnOff3==1 then
iAcc      table     gindx, giAcc3
          event_i   "i", 100+3, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff4   table     gindx, giOn4
          if iOnOff4==1 then
iAcc      table     gindx, giAcc4
          event_i   "i", 100+4, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff5   table     gindx, giOn5
          if iOnOff5==1 then
iAcc      table     gindx, giAcc5
          event_i   "i", 100+5, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff6   table     gindx, giOn6
          if iOnOff6==1 then
iAcc      table     gindx, giAcc6
          event_i   "i", 100+6, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff7   table     gindx, giOn7
          if iOnOff7==1 then
iAcc      table     gindx, giAcc7
          event_i   "i", 100+7, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff8   table     gindx, giOn8
          if iOnOff8==1 then
iAcc      table     gindx, giAcc8
          event_i   "i", 100+8, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff9   table     gindx, giOn9
          if iOnOff9==1 then
iAcc      table     gindx, giAcc9
          event_i   "i", 100+9, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff10  table     gindx, giOn10
          if iOnOff10==1 then
iAcc      table     gindx, giAcc10
          event_i   "i", 100+10, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff11  table     gindx, giOn11
          if iOnOff11==1 then
iAcc      table     gindx, giAcc11
          event_i   "i", 100+11, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff12  table     gindx, giOn12
          if iOnOff12==1 then
iAcc      table     gindx, giAcc12
          event_i   "i", 100+12, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff13  table     gindx, giOn13
          if iOnOff13==1 then
iAcc      table     gindx, giAcc13
          event_i   "i", 100+13, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff14  table     gindx, giOn14
          if iOnOff14==1 then
iAcc      table     gindx, giAcc14
          event_i   "i", 100+14, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff15  table     gindx, giOn15
          if iOnOff15==1 then
iAcc      table     gindx, giAcc15
          event_i   "i", 100+15, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
iOnOff16  table     gindx, giOn16
          if iOnOff16==1 then
iAcc      table     gindx, giAcc16
          event_i   "i", 100+16, 0, 0.001, 0.4 + (iAcc*i(gkAccLev))
          endif
gindx     wrap      gindx+1, 0, 16
          turnoff
          endin

          instr     101                                     ; BASS DRUM
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act1"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS

p3        =         2*i(gkdur1)                             ; NOTE DURATION. SCALED USING GUI 'Decay' KNOB

; SUSTAIN AND BODY OF THE SOUND
kmul      transeg   0.2, p3*0.5, -15, 0.01, p3*0.5, 0, 0    ; PARTIAL STRENGTHS MULTIPLIER USED BY GBUZZ. DECAYS FROM A SOUND WITH OVERTONES TO A SINE TONE.
kbend     transeg   0.5, 1.2, -4, 0, 1, 0, 0                ; SLIGHT PITCH BEND AT THE START OF THE NOTE
asig      gbuzz     0.5, 50*octave(gktune1)*semitone(kbend), 20, 1, kmul, gicos ; GBUZZ TONE
aenv      transeg   1, p3-0.004, -6, 0                      ; AMPLITUDE ENVELOPE FOR SUSTAIN OF THE SOUND
aatt      linseg    0, 0.004, 1                             ; SOFT ATTACK
asig      =         asig*aenv*aatt

; HARD, SHORT ATTACK OF THE SOUND
aenv      linseg    1, 0.07, 0                              ; AMPLITUDE ENVELOPE (FAST DECAY)
acps      expsega   400, 0.07, 0.001, 1, 0.001              ; FREQUENCY OF THE ATTACK SOUND. QUICKLY GLISSES FROM 400 Hz TO SUB-AUDIO
aimp      oscili    aenv, acps*octave(gktune1*0.25), gisine ; CREATE ATTACK SOUND

amix      =         ((asig*0.5)+(aimp*0.35))*gklevel1*p4*gklevel ; MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

aL, aR    pan2      amix, gkpan1                            ; PAN THE MONOPHONIC SOUND
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     102                                     ; SNARE DRUM
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act2"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS

; SOUND CONSISTS OF TWO SINE TONES, AN OCTAVE APART AND A NOISE SIGNAL
ifrq      =         342                                     ; FREQUENCY OF THE TONES
iNseDur   =         0.3 * i(gkdur2)                         ; DURATION OF THE NOISE COMPONENT
iPchDur   =         0.1 * i(gkdur2)                         ; DURATION OF THE SINE TONES COMPONENT
p3        =         iNseDur                                 ; p3 DURATION TAKEN FROM NOISE COMPONENT DURATION (ALWATS THE LONGEST COMPONENT)

; SINE TONES COMPONENT
aenv1     expseg    1, iPchDur, 0.0001, p3-iPchDur, 0.0001  ; AMPLITUDE ENVELOPE
apitch1   oscili    1, ifrq*octave(gktune2), gisine         ; SINE TONE 1
apitch2   oscili    0.25, ifrq*0.5*octave(gktune2), gisine  ; SINE TONE 2 (AN OCTAVE LOWER)
apitch    =         (apitch1+apitch2)*0.75                  ; MIX THE TWO SINE TONES

; NOISE COMPONENT
aenv2     expon     1, p3, 0.0005                           ; AMPLITUDE ENVELOPE
anoise    noise     0.75, 0                                 ; CREATE SOME NOISE
anoise    butbp     anoise, 10000*octave(gktune2), 10000    ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 1000                            ; HIGHPASS FILTER THE NOISE SIGNAL
kcf       expseg    5000, 0.1, 3000, p3-0.2, 3000           ; CUTOFF FREQUENCY FOR A LOWPASS FILTER
anoise    butlp     anoise, kcf                             ; LOWPASS FILTER THE NOISE SIGNAL
amix      =         ((apitch*aenv1)+(anoise*aenv2))*gklevel2*p4*gklevel ; MIX AUDIO SIGNALS AND SCALE ACCORDING TO GUI 'Level' CONTROL
aL, aR    pan2      amix, i(gkpan2)                         ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     103                                     ; OPEN HIGH HAT
          xtratim   0.1
kFrq1     =         296*octave(gktune3)                     ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*octave(gktune3)
kFrq3     =         365*octave(gktune3)
kFrq4     =         348*octave(gktune3)
kFrq5     =         420*octave(gktune3)
kFrq6     =         835*octave(gktune3)
p3        =         0.5*i(gkdur3)                           ; DURATION OF THE NOTE

; SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
; PITCHED ELEMENT
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0                ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                                    ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                      ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6                  ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*octave(gktune3), 5000, 1     ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                              ; HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                              ; ...AND AGAIN
amix      =         amix*aenv                               ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                                  ; GENERATE SOME WHITE NOISE
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0                ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, p3-0.1, 9000          ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                             ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                            ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                             ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*gklevel3*p4*0.55*gklevel
aL, aR    pan2      amix, gkpan3                            ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND TO OUTPUTS
; kactive active p1+1    ;CHECK NUMBER OF ACTIVE INSTANCES OF CLOSED HIGH HAT INSTRUMENT
; if kactive>0 then   ;IF HIGH-HAT CLOSED IS ACTIVE...
; turnoff    ;TURN OFF THIS INSTRUMENT
; endif
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act3"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
          endin

          instr     104                                     ; CLOSED HIGH HAT
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act4"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kFrq1     =         296*octave(gktune4)                     ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*octave(gktune4)
kFrq3     =         365*octave(gktune4)
kFrq4     =         348*octave(gktune4)
kFrq5     =         420*octave(gktune4)
kFrq6     =         835*octave(gktune4)
idur      =         0.088*i(gkdur4)                         ; DURATION OF THE NOTE
p3        =         limit(idur, 0.1, 10)                    ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)

iactive   active    p1-1                                    ; SENSE ACTIVITY OF PREVIOUS INSTRUMENT (OPEN HIGH HAT)
          if iactive>0 then                                 ; IF 'OPEN HIGH HAT' IS ACTIVE...
          turnoff2  p1-1, 0, 0                              ; TURN IT OFF (CLOSED HIGH HAT TAKES PRESIDENCE)
          chnset    gkoff, "Act3"                           ; TURN OFF ACTIVE LIGHT FOR OPEN HIGH HAT
          endif

; PITCHED ELEMENT
aenv      expsega   1, idur, 0.001, 1, 0.001                ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                                    ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                      ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6                  ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*octave(gktune4), 5000, 1     ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                              ; HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                              ; ...AND AGAIN
amix      =         amix*aenv                               ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                                  ; GENERATE SOME WHITE NOISE
aenv      expsega   1, idur, 0.001, 1, 0.001                ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, idur-0.1, 9000        ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                             ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                            ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                             ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*gklevel4*p4*0.55*gklevel
aL, aR    pan2      amix, gkpan4                            ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND TO OUTPUTS
          endin

          instr     105                                     ; HIGH TOM
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act5"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         200 * octave(i(gktune5))                ; FREQUENCY
p3        =         0.5 * i(gkdur5)                         ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001                       ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1                  ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine        ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001                        ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                               ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 400*octave(i(gktune5)), 800, 1  ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100*octave(i(gktune5))          ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 1000*octave(i(gktune5))         ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse                        ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*gklevel5*p4*gklevel
aL, aR    pan2      amix, gkpan5                            ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     106                                     ; MID TOM
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act6"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         133*octave(i(gktune6))                  ; FREQUENCY
p3        =         0.6 * i(gkdur6)                         ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001                       ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1                  ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine        ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001                        ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                               ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 400*octave(i(gktune6)), 800, 1  ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100*octave(i(gktune6))          ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 600*octave(i(gktune6))          ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse                        ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*gklevel6*p4*gklevel
aL, aR    pan2      amix, i(gkpan6)                         ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     107                                     ; LOW TOM
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act7"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         90 * octave(i(gktune7))                 ; FREQUENCY
p3        =         0.7*i(gkdur7)                           ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001                       ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1                  ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine        ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001                        ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                               ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 40*octave(gktune7), 800, 1      ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100*octave(i(gktune7))          ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 600*octave(i(gktune7))          ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse                        ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*gklevel7*p4*gklevel
aL, aR    pan2      amix, i(gkpan7)                         ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     108                                     ; CYMBAL
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act8"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kFrq1     =         296*octave(gktune8)                     ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*octave(gktune8)
kFrq3     =         365*octave(gktune8)
kFrq4     =         348*octave(gktune8)
kFrq5     =         420*octave(gktune8)
kFrq6     =         835*octave(gktune8)
p3        =         2*i(gkdur8)                             ; DURATION OF THE NOTE

; SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
; PITCHED ELEMENT
aenv      expon     1, p3, 0.0001                           ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                                    ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                      ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6                  ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000 *octave(gktune8), 5000, 1    ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 10000                             ; HIGHPASS FILTER THE SOUND
amix      butlp     amix, 12000                             ; LOWPASS FILTER THE SOUND...
amix      butlp     amix, 12000                             ; AND AGAIN...
amix      =         amix*aenv                               ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                                  ; GENERATE SOME WHITE NOISE
aenv      expsega   1, 0.3, 0.07, p3-0.1, 0.00001           ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    14000, 0.7, 7000, p3-0.1, 5000          ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                             ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                            ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                             ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*gklevel8*p4*0.85*gklevel
aL, aR    pan2      amix, i(gkpan8)                         ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND TO OUTPUTS
          endin

          instr     109                                     ; RIM SHOT
          xtratim   0.1
iTR808RimShot ftgenonce 0, 0, 1024, 10, 0.971, 0.269, 0.041, 0.054, 0.011, 0.013, 0.08, 0.0065, 0.005, 0.004, 0.003, \
                      0.003, 0.002, 0.002, 0.002, 0.002, 0.002, 0.001, 0.001, 0.001, 0.001, 0.001, 0.002, 0.001, \
                      0.001 ; WAVEFORM FOR TR808 RIMSHOT
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act9"                      ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
idur      =         0.027*i(gkdur9)                         ; NOTE DURATION
p3        =         limit(idur, 0.1, 10)                    ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)

; RING
aenv1     expsega   1, idur, 0.001, 1, 0.001                ; AMPLITUDE ENVELOPE FOR SUSTAIN ELEMENT OF SOUND
ifrq1     =         1700*octave(i(gktune9))                 ; FREQUENCY OF SUSTAIN ELEMENT OF SOUND
aring     oscili    1, ifrq1, iTR808RimShot, 0              ; CREATE SUSTAIN ELEMENT OF SOUND
aring     butbp     aring, ifrq1, ifrq1*8
aring     =         aring*(aenv1-0.001)*0.5                 ; APPLY AMPLITUDE ENVELOPE

; NOISE
anoise    noise     1, 0                                    ; CREATE A NOISE SIGNAL
aenv2     expsega   1, 0.002, 0.8, 0.005, 0.5, idur-0.002-0.005, 0.0001, 1, 0.0001 ; CREATE AMPLITUDE ENVELOPE
anoise    buthp     anoise, 800                             ; HIGHPASS FILTER THE NOISE SOUND
kcf       expseg    4000, p3, 20                            ; CUTOFF FREQUENCY FUNCTION FOR LOWPASS FILTER
anoise    butlp     anoise, kcf                             ; LOWPASS FILTER THE SOUND
anoise    =         anoise*(aenv2-0.001)                    ; APPLY ENVELOPE TO NOISE SIGNAL

; MIX
amix      =         (aring+anoise)*gklevel9*p4*0.8*gklevel
aL, aR    pan2      amix, gkpan9                            ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND TO OUTPUTS
          endin

          instr     110                                     ; CLAVES
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act10"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         2500*octave(i(gktune10))                ; FREQUENCY OF OSCILLATOR
idur      =         0.045  * i(gkdur10)                     ; DURATION OF THE NOTE
p3        =         limit(idur, 0.1, 10)                    ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
aenv      expsega   1, idur, 0.001, 1, 0.001                ; AMPLITUDE ENVELOPE
afmod     expsega   3, 0.00005, 1, 1, 1                     ; FREQUENCY MODULATION ENVELOPE. GIVES THE SOUND A LITTLE MORE ATTACK.
asig      oscili    -(aenv-0.001), ifrq*afmod, gisine, 0    ; AUDIO OSCILLATOR
asig      =         asig*0.4*gklevel10*p4*gklevel           ; RESCALE AMPLITUDE
aL, aR    pan2      asig, gkpan10                           ; PAN MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     111                                     ; COWBELL
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act11"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq1     =         562 * octave(i(gktune11))               ; FREQUENCIES OF THE TWO OSCILLATORS
ifrq2     =         845 * octave(i(gktune11))               ;
ipw       =         0.5                                     ; PULSE WIDTH OF THE OSCILLATOR
idur      =         0.7                                     ; NOTE DURATION
ishp      =         -30
idur      =         0.7                                     ; NOTE DURATION
p3        =         idur*i(gkdur11)                         ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
ishape    =         -30                                     ; SHAPE OF THE CURVES IN THE AMPLITUDE ENVELOPE
kenv1     transeg   1, p3*0.3, ishape, 0.2, p3*0.7, ishape, 0.2 ; FIRST AMPLITUDE ENVELOPE - PRINCIPALLY THE ATTACK OF THE NOTE
kenv2     expon     1, p3, 0.0005                           ; SECOND AMPLITUDE ENVELOPE - THE SUSTAIN PORTION OF THE NOTE
kenv      =         kenv1*kenv2                             ; COMBINE THE TWO ENVELOPES
itype     =         2                                       ; WAVEFORM FOR VCO2 (2=PULSE)
a1        vco2      0.65, ifrq1, itype, ipw                 ; CREATE THE TWO OSCILLATORS
a2        vco2      0.65, ifrq2, itype, ipw
amix      =         a1+a2                                   ; MIX THE TWO OSCILLATORS
iLPF2     =         10000                                   ; LOWPASS FILTER RESTING FREQUENCY
kcf       expseg    12000, 0.07, iLPF2, 1, iLPF2            ; LOWPASS FILTER CUTOFF FREQUENCY ENVELOPE
alpf      butlp     amix, kcf                               ; LOWPASS FILTER THE MIX OF THE TWO OSCILLATORS (CREATE A NEW SIGNAL)
abpf      reson     amix, ifrq2, 25                         ; BANDPASS FILTER THE MIX OF THE TWO OSCILLATORS (CREATE A NEW SIGNAL)
amix      dcblock2  (abpf*0.06*kenv1)+(alpf*0.5)+(amix*0.9) ; MIX ALL SIGNALS AND BLOCK DC OFFSET
amix      buthp     amix, 700                               ; HIGHPASS FILTER THE MIX OF ALL SIGNALS
amix      =         amix*0.07*kenv*p4*gklevel11*gklevel     ; RESCALE AMPLITUDE
aL, aR    pan2      amix, i(gkpan11)                        ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     112                                     ; CLAP
; ;xtratim 0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act12"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
iTimGap   =         0.01                                    ; GAP BETWEEN EVENTS DURING ATTACK PORTION OF CLAP
idur1     =         0.02                                    ; DURING OF THE THREE INITIAL 'CLAPS'
idur2     =         2*i(gkdur12)                            ; DURATION OF THE FOURTH, MAIN, CLAP
idens     =         8000                                    ; DENSITY OF THE NOISE SIGNAL USED TO FORM THE CLAPS
iamp1     =         0.5                                     ; AMPLITUDE OF AUDIO BEFORE BANDPASS FILTER IN OUTPUT
iamp2     =         1                                       ; AMPLITUDE OF AUDIO AFTER BANDPASS FILTER IN OUTPUT
          if frac(p1)==0 then                               ; IF THIS IS THE INITIAL NOTE (p1 WILL BE AN INTEGER)
; del.  dur  env.shape
          event_i   "i", p1+0.1, 0, idur1, p4               ; CALL THIS INSTRUMENT 4 TIMES. ADD A FRACTION ONTO p1 TO BE ABLE TO DIFFERENTIATE THESE SUBSEQUENT NOTES
          event_i   "i", p1+0.1, iTimGap, idur1, p4
          event_i   "i", p1+0.1, iTimGap*2, idur1, p4
          event_i   "i", p1+0.1, iTimGap*3, idur2, p4
          else
kenv      transeg   1, p3, -25, 0                           ; AMPLITUDE ENVELOPE
iamp      random    0.7, 1                                  ; SLIGHT RANDOMISATION OF AMPLITUDE
anoise    dust2     kenv*iamp, idens                        ; CREATE NOISE SIGNAL

iBPF      =         1100*octave(i(gktune12))                ; FREQUENCY OF THE BANDPASS FILTER
ibw       =         2000*octave(i(gktune12))                ; BANDWIDTH OF THE BANDPASS FILTER
iHPF      =         1000                                    ; FREQUENCY OF A HIGHPASS FILTER
iLPF      =         1                                       ; SCALER FOR FREQUENCY OF A LOWPASS FILTER
kcf       expseg    8000, 0.07, 1700, 1, 800, 2, 500, 1, 500 ; CREATE CUTOFF FREQUENCY ENVELOPE
asig      butlp     anoise, kcf*iLPF                        ; LOWPASS FILTER THE SOUND
asig      buthp     asig, iHPF                              ; HIGHPASS FILTER THE SOUND
ares      reson     asig, iBPF, ibw, 1                      ; BANDPASS FILTER THE SOUND (CREATE A NEW SIGNAL)
asig      dcblock2  (asig*iamp1)+(ares*iamp2)               ; MIX BANDPASS FILTERED AND NON-BANDPASS FILTERED SOUND ELEMENTS
asig      =         asig*p4*i(gklevel12)*1.75*gklevel       ; SCALE AMPLITUDE
aL, aR    pan2      asig, i(gkpan12)                        ; PAN MONOPHONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endif
          endin

          instr     113                                     ; MARACA
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act13"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
idur      =         0.07*i(gkdur13)                         ; DURATION 3
p3        =         limit(idur, 0.1, 10)                    ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
iHPF      limit     6000*octave(i(gktune13)), 20, sr/2      ; HIGHPASS FILTER FREQUENCY
iLPF      limit     12000*octave(i(gktune13)), 20, sr/3     ; LOWPASS FILTER FREQUENCY. (LIMIT MAXIMUM TO PREVENT OUT OF RANGE VALUES)
; AMPLITUDE ENVELOPE
iBP1      =         0.4                                     ; BREAK-POINT 1
iDur1     =         0.014*i(gkdur13)                        ; DURATION 1
iBP2      =         1                                       ; BREAKPOINT 2
iDur2     =         0.01 *i(gkdur13)                        ; DURATION 2
iBP3      =         0.05                                    ; BREAKPOINT 3
p3        =         limit(idur, 0.1, 10)                    ; LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
aenv      expsega   iBP1, iDur1, iBP2, iDur2, iBP3          ; CREATE AMPLITUDE ENVELOPE
anoise    noise     0.75, 0                                 ; CREATE A NOISE SIGNAL
anoise    buthp     anoise, iHPF                            ; HIGHPASS FILTER THE SOUND
anoise    butlp     anoise, iLPF                            ; LOWPASS FILTER THE SOUND
anoise    =         anoise*aenv*p4*gklevel13*gklevel        ; SCALE THE AMPLITUDE
aL, aR    pan2      anoise, i(gkpan13)                      ; PAN THE MONOPONIC SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO OUTPUTS
          endin

          instr     114                                     ; HIGH CONGA
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act14"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         420*octave(i(gktune14))                 ; FREQUENCY OF NOTE
p3        =         0.22*i(gkdur14)                         ; DURATION OF NOTE
aenv      transeg   0.7, 1/ifrq, 1, 1, p3, -6, 0.001        ; AMPLITUDE ENVELOPE
afrq      expsega   ifrq*3, 0.25/ifrq, ifrq, 1, ifrq        ; FREQUENCY ENVELOPE (CREATE A SHARPER ATTACK)
asig      oscili    -aenv*0.25, afrq, gisine                ; CREATE THE AUDIO OSCILLATOR
asig      =         asig*p4*gklevel14*gklevel               ; SCALE THE AMPLITUDE
aL, aR    pan2      asig, gkpan14                           ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO THE OUTPUTS
          endin

          instr     115                                     ; MID CONGA
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act15"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         310*octave(i(gktune15))                 ; FREQUENCY OF NOTE
p3        =         0.33*i(gkdur15)                         ; DURATION OF NOTE
aenv      transeg   0.7, 1/ifrq, 1, 1, p3, -6, 0.001        ; AMPLITUDE ENVELOPE
afrq      expsega   ifrq*3, 0.25/ifrq, ifrq, 1, ifrq        ; FREQUENCY ENVELOPE (CREATE A SHARPER ATTACK)
asig      oscili    -aenv*0.25, afrq, gisine                ; CREATE THE AUDIO OSCILLATOR
asig      =         asig*p4*gklevel15*gklevel               ; SCALE THE AMPLITUDE
aL, aR    pan2      asig, gkpan15                           ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO THE OUTPUTS
          endin

          instr     116                                     ; LOW CONGA
          xtratim   0.1
krelease  release                                           ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act16"                     ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
ifrq      =         227*octave(i(gktune16))                 ; FREQUENCY OF NOTE
p3        =         0.41*i(gkdur16)                         ; DURATION OF NOTE
aenv      transeg   0.7, 1/ifrq, 1, 1, p3, -6, 0.001        ; AMPLITUDE ENVELOPE
afrq      expsega   ifrq*3, 0.25/ifrq, ifrq, 1, ifrq        ; FREQUENCY ENVELOPE (CREATE A SHARPER ATTACK)
asig      oscili    -aenv*0.25, afrq, gisine                ; CREATE THE AUDIO OSCILLATOR
asig      =         asig*p4*gklevel16*gklevel               ; SCALE THE AMPLITUDE
aL, aR    pan2      asig, gkpan16                           ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL*4.7, aR*4.7                          ; SEND AUDIO TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
