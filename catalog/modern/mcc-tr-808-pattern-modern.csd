<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tr-808-pattern-modern.csd: TR-808
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

gsine@global:i = ftgen(0, 0, 1024, 10, 1)             // a sine wave
gcos@global:i = ftgen(0, 0, 65536, 9, 1, 1, 90)       // a cosine wave
goff@global:k init 0
// 1, 2, 3, 4, 5, 6, 7, 8, 9,10,11,12,13,14,15,16
giOn1@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0) // BD
giOn2@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0) // SN
giOn3@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0) // hho
giOn4@global:i = ftgen(0, 0, 16, 2, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1) // hhcl
giOn5@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Hi Tom
giOn6@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Mid Tom
giOn7@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0) // Lo Tom
giOn8@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0) // Cym
giOn9@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Rimshot
giOn10@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0) // Claves
giOn11@global:i = ftgen(0, 0, 16, 2, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1) // Cowbell
giOn12@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0) // Clap
giOn13@global:i = ftgen(0, 0, 16, 2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0) // Maraca
giOn14@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0) // Hi Conga
giOn15@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0) // Mid Conga
giOn16@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1) // Lo Conga
giAcc1@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // BD
giAcc2@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // SN
giAcc3@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // hho
giAcc4@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0) // hhcl
giAcc5@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Hi Tom
giAcc6@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Mid Tom
giAcc7@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0) // Lo Tom
giAcc8@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0) // Cym
giAcc9@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Rimshot
giAcc10@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Claves
giAcc11@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Cowbell
giAcc12@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // Clap
giAcc13@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0) // Maraca
giAcc14@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0) // Hi Conga
giAcc15@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0) // Mid Conga
giAcc16@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0) // Lo Conga
gblank@global:i = ftgen(0, 0, 16, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // blank

instr 1                                               // read in widgets, scan MIDI notes played and relay to drum sounds
  gPlay@global:k init 0                               // Play
  gStop@global:k init 1                               // Stop
  if trigger(gPlay, 0.5, 0) == 1 then
  gOnOff@global:k = 1
  elseif trigger(gStop, 0.5, 0) == 1 then
  gOnOff = 0
  endif

  // read in widgets
  glevel1@global:k init 1                             // Bass drum: Level, 0 to 2
  glevel2@global:k init 1                             // Snare: Level, 0 to 2
  glevel3@global:k init 1                             // Open hi-hat: Level, 0 to 2
  glevel4@global:k init 1                             // Closed hi-hat: Level, 0 to 2
  glevel5@global:k init 1                             // High tom: Level, 0 to 2
  glevel6@global:k init 1                             // Mid tom: Level, 0 to 2
  glevel7@global:k init 1                             // Low tom: Level, 0 to 2
  glevel8@global:k init 1                             // Cymbal: Level, 0 to 2
  glevel9@global:k init 1                             // Rim shot: Level, 0 to 2
  glevel10@global:k init 1                            // Claves: Level, 0 to 2
  glevel11@global:k init 1                            // Cowbell: Level, 0 to 2
  glevel12@global:k init 1                            // Clap: Level, 0 to 2
  glevel13@global:k init 1                            // Maraca: Level, 0 to 2
  glevel14@global:k init 1                            // High conga: Level, 0 to 2
  glevel15@global:k init 1                            // Mid conga: Level, 0 to 2
  glevel16@global:k init 1                            // Low conga: Level, 0 to 2
  gtune1@global:k init 0                              // Bass drum: Tune, -2 to 2
  gtune2@global:k init 0                              // Snare: Tune, -2 to 2
  gtune3@global:k init 0                              // Open hi-hat: Tune, -2 to 2
  gtune4@global:k init 0                              // Closed hi-hat: Tune, -2 to 2
  gtune5@global:k init 0                              // High tom: Tune, -2 to 2
  gtune6@global:k init 0                              // Mid tom: Tune, -2 to 2
  gtune7@global:k init 0                              // Low tom: Tune, -2 to 2
  gtune8@global:k init 0                              // Cymbal: Tune, -2 to 2
  gtune9@global:k init 0                              // Rim shot: Tune, -2 to 2
  gtune10@global:k init 0                             // Claves: Tune, -2 to 2
  gtune11@global:k init 0                             // Cowbell: Tune, -2 to 2
  gtune12@global:k init 0                             // Clap: Tune, -2 to 2
  gtune13@global:k init 0                             // Maraca: Tune, -2 to 2
  gtune14@global:k init 0                             // High conga: Tune, -2 to 2
  gtune15@global:k init 0                             // Mid conga: Tune, -2 to 2
  gtune16@global:k init 0                             // Low conga: Tune, -2 to 2
  gdur1@global:k init 1                               // Bass drum: Decay, 0.25 to 2
  gdur2@global:k init 1                               // Snare: Decay, 0.25 to 2
  gdur3@global:k init 1                               // Open hi-hat: Decay, 0.25 to 2
  gdur4@global:k init 1                               // Closed hi-hat: Decay, 0.25 to 2
  gdur5@global:k init 1                               // High tom: Decay, 0.25 to 2
  gdur6@global:k init 1                               // Mid tom: Decay, 0.25 to 2
  gdur7@global:k init 1                               // Low tom: Decay, 0.25 to 2
  gdur8@global:k init 1                               // Cymbal: Decay, 0.25 to 2
  gdur9@global:k init 1                               // Rim shot: Decay, 0.25 to 2
  gdur10@global:k init 1                              // Claves: Decay, 0.25 to 2
  gdur11@global:k init 1                              // Cowbell: Decay, 0.25 to 2
  gdur12@global:k init 1                              // Clap: Decay, 0.25 to 2
  gdur13@global:k init 1                              // Maraca: Decay, 0.25 to 2
  gdur14@global:k init 1                              // High conga: Decay, 0.25 to 2
  gdur15@global:k init 1                              // Mid conga: Decay, 0.25 to 2
  gdur16@global:k init 1                              // Low conga: Decay, 0.25 to 2
  gpan1@global:k init 0.5                             // Bass drum: Pan, 0 to 1
  gpan2@global:k init 0.5                             // Snare: Pan, 0 to 1
  gpan3@global:k init 0.5                             // Open hi-hat: Pan, 0 to 1
  gpan4@global:k init 0.5                             // Closed hi-hat: Pan, 0 to 1
  gpan5@global:k init 0.5                             // High tom: Pan, 0 to 1
  gpan6@global:k init 0.5                             // Mid tom: Pan, 0 to 1
  gpan7@global:k init 0.5                             // Low tom: Pan, 0 to 1
  gpan8@global:k init 0.5                             // Cymbal: Pan, 0 to 1
  gpan9@global:k init 0.5                             // Rim shot: Pan, 0 to 1
  gpan10@global:k init 0.5                            // Claves: Pan, 0 to 1
  gpan11@global:k init 0.5                            // Cowbell: Pan, 0 to 1
  gpan12@global:k init 0.5                            // Clap: Pan, 0 to 1
  gpan13@global:k init 0.5                            // Maraca: Pan, 0 to 1
  gpan14@global:k init 0.5                            // High conga: Pan, 0 to 1
  gpan15@global:k init 0.5                            // Mid conga: Pan, 0 to 1
  gpan16@global:k init 0.5                            // Low conga: Pan, 0 to 1
  gsound@global:k init 1                              // Sound, 1 to 16: Bass Drum | Snare | Open HH | Cl. HH | Hi Tom | Mid Tom | Lo Tom | Cymbal | Rimshot | Claves | Cowbell | Clap | Maraca | Hi Conga | Mid Conga | Lo Conga
  gkOn1@global:k init 1                               // Steps: 1
  gkOn2@global:k init 0                               // Steps: 2
  gkOn3@global:k init 0                               // Steps: 3
  gkOn4@global:k init 1                               // Steps: 4
  gkOn5@global:k init 1                               // Steps: 5
  gkOn6@global:k init 0                               // Steps: 6
  gkOn7@global:k init 0                               // Steps: 7
  gkOn8@global:k init 0                               // Steps: 8
  gkOn9@global:k init 1                               // Steps: 9
  gkOn10@global:k init 0                              // Steps: 10
  gkOn11@global:k init 0                              // Steps: 11
  gkOn12@global:k init 1                              // Steps: 12
  gkOn13@global:k init 0                              // Steps: 13
  gkOn14@global:k init 1                              // Steps: 14
  gkOn15@global:k init 0                              // Steps: 15
  gkOn16@global:k init 0                              // Steps: 16
  gkAcc1@global:k init 1                              // Accents: 1
  gkAcc2@global:k init 0                              // Accents: 2
  gkAcc3@global:k init 0                              // Accents: 3
  gkAcc4@global:k init 0                              // Accents: 4
  gkAcc5@global:k init 0                              // Accents: 5
  gkAcc6@global:k init 0                              // Accents: 6
  gkAcc7@global:k init 0                              // Accents: 7
  gkAcc8@global:k init 0                              // Accents: 8
  gkAcc9@global:k init 0                              // Accents: 9
  gkAcc10@global:k init 0                             // Accents: 10
  gkAcc11@global:k init 0                             // Accents: 11
  gkAcc12@global:k init 0                             // Accents: 12
  gkAcc13@global:k init 0                             // Accents: 13
  gkAcc14@global:k init 0                             // Accents: 14
  gkAcc15@global:k init 0                             // Accents: 15
  gkAcc16@global:k init 0                             // Accents: 16
  gclear@global:k init 0                              // Clear
  gsave@global:k init 0                               // Save
  gload@global:k init 0                               // Load
  gpattern@global:k init 1                            // Pattern, 1 to 16: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16
  gAccLev@global:k init 0.4                           // Accent level, 0 to 1
  gtempo@global:k init 70                             // Tempo, 10 to 500
  gswing@global:k init 0                              // Swing, 0 to 0.5
  glevel@global:k init 1                              // Level, 0 to 2

  kcontrol:k init 0                                   // Local control
  if kcontrol == 1 then                               // host control over start stop and tempo
  gtempo = chnget:k("HOST_BPM")
  gOnOff = chnget:k("IS_PLAYING")
  if changed(gtempo) == 1 then
  chnset gtempo, "tempo"
  endif
  if changed(gOnOff) == 1 then
  chnset gOnOff, "OnOff"
  endif
  endif

  // start/stop sequencer
  trig:k = changed(gOnOff)                            // if Run/Stop button is changed...
  if trig == 1 then
  if gOnOff == 1 then                                 // ...if Run/Stop has been changed to 'Run'...
  event "i", 3, 0, -1                                 // ...start instr 3 playing a held note
  else                                                // otherwise...
  event "i", -3, 0, 0                                 // ...stop instr 3 playing
  endif
  endif

  // clear sequences for all drum sounds
  trig = changed(gclear)
  if trig == 1 then
  tablecopy giOn1, gblank                             // copy blank table over existing sequence for voice 1
  tablecopy giOn2, gblank                             // repeat for every other voice
  tablecopy giOn3, gblank
  tablecopy giOn4, gblank
  tablecopy giOn5, gblank
  tablecopy giOn6, gblank
  tablecopy giOn7, gblank
  tablecopy giOn8, gblank
  tablecopy giOn9, gblank
  tablecopy giOn10, gblank
  tablecopy giOn11, gblank
  tablecopy giOn12, gblank
  tablecopy giOn13, gblank
  tablecopy giOn14, gblank
  tablecopy giOn15, gblank
  tablecopy giOn16, gblank
  tablecopy giAcc1, gblank
  tablecopy giAcc2, gblank
  tablecopy giAcc3, gblank
  tablecopy giAcc4, gblank
  tablecopy giAcc5, gblank
  tablecopy giAcc6, gblank
  tablecopy giAcc7, gblank
  tablecopy giAcc8, gblank
  tablecopy giAcc9, gblank
  tablecopy giAcc10, gblank
  tablecopy giAcc11, gblank
  tablecopy giAcc12, gblank
  tablecopy giAcc13, gblank
  tablecopy giAcc14, gblank
  tablecopy giAcc15, gblank
  tablecopy giAcc16, gblank
  endif

  // store sequence tables
  trig = changed(gsave)                               // if save button is toggled...
  igoto SKIP
  if trig == 1 then
  reinit SAVE_TABLES                                  // begin a reinitialisation pass from label (ftsave operates only at i-time)
  endif
SAVE_TABLES:
  SFileName:S = sprintf("TR-808_pattern.%d.txt", i(gpattern)) // create the file name (string variable) that will be used to name the text file that will contain the pattern data
  ftsave SFileName, 1, giOn1, giOn2, giOn3, giOn4, giOn5, giOn6, giOn7, giOn8, giOn9, giOn10, giOn11, giOn12, giOn13, giOn14, giOn15, giOn16, giAcc1, giAcc2, giAcc3, giAcc4, giAcc5, giAcc6, giAcc7, giAcc8, giAcc9, giAcc10, giAcc11, giAcc12, giAcc13, giAcc14, giAcc15, giAcc16 // save all tables (on information and accents) to a text file in the pwd
  rireturn
SKIP:

  // load sequence tables
  trig = changed(gload)                               // if load button is toggled...
  igoto SKIP2
  if trig == 1 then
  reinit LOAD_TABLES                                  // begin a reinitialisation pass from label (ftload operates only at i-time)
  endif
LOAD_TABLES:
  SFileName = sprintf("TR-808_pattern.%d.txt", i(gpattern)) // create the file name (string variable) that will be the name of the file from which data will be retrieved
  ftload SFileName, 1, giOn1, giOn2, giOn3, giOn4, giOn5, giOn6, giOn7, giOn8, giOn9, giOn10, giOn11, giOn12, giOn13, giOn14, giOn15, giOn16, giAcc1, giAcc2, giAcc3, giAcc4, giAcc5, giAcc6, giAcc7, giAcc8, giAcc9, giAcc10, giAcc11, giAcc12, giAcc13, giAcc14, giAcc15, giAcc16 // load all tables (on information and accents) to a text file in the pwd
  rireturn
SKIP2:

  // update sequence display
  trig = changed(gsound, gclear, gload)
  if trig == 1 then

  val:k = tablekt:k(1 - 1, giOn1 + gsound - 1)
  chnset val, "On1"
  val = tablekt:k(1 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc1"
  val = tablekt:k(2 - 1, giOn1 + gsound - 1)
  chnset val, "On2"
  val = tablekt:k(2 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc2"
  val = tablekt:k(3 - 1, giOn1 + gsound - 1)
  chnset val, "On3"
  val = tablekt:k(3 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc3"
  val = tablekt:k(4 - 1, giOn1 + gsound - 1)
  chnset val, "On4"
  val = tablekt:k(4 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc4"
  val = tablekt:k(5 - 1, giOn1 + gsound - 1)
  chnset val, "On5"
  val = tablekt:k(5 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc5"
  val = tablekt:k(6 - 1, giOn1 + gsound - 1)
  chnset val, "On6"
  val = tablekt:k(6 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc6"
  val = tablekt:k(7 - 1, giOn1 + gsound - 1)
  chnset val, "On7"
  val = tablekt:k(7 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc7"
  val = tablekt:k(8 - 1, giOn1 + gsound - 1)
  chnset val, "On8"
  val = tablekt:k(8 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc8"
  val = tablekt:k(9 - 1, giOn1 + gsound - 1)
  chnset val, "On9"
  val = tablekt:k(9 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc9"
  val = tablekt:k(10 - 1, giOn1 + gsound - 1)
  chnset val, "On10"
  val = tablekt:k(10 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc10"
  val = tablekt:k(11 - 1, giOn1 + gsound - 1)
  chnset val, "On11"
  val = tablekt:k(11 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc11"
  val = tablekt:k(12 - 1, giOn1 + gsound - 1)
  chnset val, "On12"
  val = tablekt:k(12 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc12"
  val = tablekt:k(13 - 1, giOn1 + gsound - 1)
  chnset val, "On13"
  val = tablekt:k(13 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc13"
  val = tablekt:k(14 - 1, giOn1 + gsound - 1)
  chnset val, "On14"
  val = tablekt:k(14 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc14"
  val = tablekt:k(15 - 1, giOn1 + gsound - 1)
  chnset val, "On15"
  val = tablekt:k(15 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc15"
  val = tablekt:k(16 - 1, giOn1 + gsound - 1)
  chnset val, "On16"
  val = tablekt:k(16 - 1, giAcc1 + gsound - 1)
  chnset val, "Acc16"
  endif

  // update table if sequence button changed

  trig = changed(gkOn1)
  if trig == 1 then
  tablewkt gkOn1, 1 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc1)
  if trig == 1 then
  tablewkt gkAcc1, 1 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn2)
  if trig == 1 then
  tablewkt gkOn2, 2 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc2)
  if trig == 1 then
  tablewkt gkAcc2, 2 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn3)
  if trig == 1 then
  tablewkt gkOn3, 3 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc3)
  if trig == 1 then
  tablewkt gkAcc3, 3 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn4)
  if trig == 1 then
  tablewkt gkOn4, 4 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc4)
  if trig == 1 then
  tablewkt gkAcc4, 4 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn5)
  if trig == 1 then
  tablewkt gkOn5, 5 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc5)
  if trig == 1 then
  tablewkt gkAcc5, 5 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn6)
  if trig == 1 then
  tablewkt gkOn6, 6 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc6)
  if trig == 1 then
  tablewkt gkAcc6, 6 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn7)
  if trig == 1 then
  tablewkt gkOn7, 7 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc7)
  if trig == 1 then
  tablewkt gkAcc7, 7 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn8)
  if trig == 1 then
  tablewkt gkOn8, 8 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc8)
  if trig == 1 then
  tablewkt gkAcc8, 8 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn9)
  if trig == 1 then
  tablewkt gkOn9, 9 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc9)
  if trig == 1 then
  tablewkt gkAcc9, 9 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn10)
  if trig == 1 then
  tablewkt gkOn10, 10 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc10)
  if trig == 1 then
  tablewkt gkAcc10, 10 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn11)
  if trig == 1 then
  tablewkt gkOn11, 11 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc11)
  if trig == 1 then
  tablewkt gkAcc11, 11 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn12)
  if trig == 1 then
  tablewkt gkOn12, 12 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc12)
  if trig == 1 then
  tablewkt gkAcc12, 12 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn13)
  if trig == 1 then
  tablewkt gkOn13, 13 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc13)
  if trig == 1 then
  tablewkt gkAcc13, 13 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn14)
  if trig == 1 then
  tablewkt gkOn14, 14 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc14)
  if trig == 1 then
  tablewkt gkAcc14, 14 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn15)
  if trig == 1 then
  tablewkt gkOn15, 15 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc15)
  if trig == 1 then
  tablewkt gkAcc15, 15 - 1, giAcc1 + gsound - 1
  endif
  trig = changed(gkOn16)
  if trig == 1 then
  tablewkt gkOn16, 16 - 1, giOn1 + gsound - 1
  endif
  trig = changed(gkAcc16)
  if trig == 1 then
  tablewkt gkAcc16, 16 - 1, giAcc1 + gsound - 1
  endif
endin

instr 2                                               // read MIDI and trigger notes
  num:i = p4                                          // read in MIDI note number
  idb:i = -30 + p5 * (0 - (-30)) / 127                // read in MIDI note velocity (will be used as a decibel value)
  iinstr:i = wrap:i(num, 0, 16)                       // map MIDI note numbers (range: 0 - 127) to drum sound number (0 - 15)
  event_i "i", 101 + iinstr, 0, 0.001, ampdbfs(idb)   // call the relevant instrument and send amplitude value as p4
endin

instr 3                                               // play sequence
  gndx@global:i = 0
  tick:k = metro((gtempo * 4) / 60)

  // swing
  SwingBeat:k init 0
  SwingTime:k = (SwingBeat == 1 ? (60 * gswing) / (gtempo * 4) : 0)
  if tick == 1 then
  SwingBeat = abs(SwingBeat - 1)                      // flip between zero and 1
  endif

  schedkwhen tick, 0, 0, 4, SwingTime, 0.001
endin

instr 4                                               // test for note on sequence step

  OnOff1:i = table:i(gndx, giOn1)
  if OnOff1 == 1 then
  Acc:i = table:i(gndx, giAcc1)
  event_i "i", 100 + 1, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff2:i = table:i(gndx, giOn2)
  if OnOff2 == 1 then
  Acc = table:i(gndx, giAcc2)
  event_i "i", 100 + 2, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff3:i = table:i(gndx, giOn3)
  if OnOff3 == 1 then
  Acc = table:i(gndx, giAcc3)
  event_i "i", 100 + 3, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff4:i = table:i(gndx, giOn4)
  if OnOff4 == 1 then
  Acc = table:i(gndx, giAcc4)
  event_i "i", 100 + 4, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff5:i = table:i(gndx, giOn5)
  if OnOff5 == 1 then
  Acc = table:i(gndx, giAcc5)
  event_i "i", 100 + 5, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff6:i = table:i(gndx, giOn6)
  if OnOff6 == 1 then
  Acc = table:i(gndx, giAcc6)
  event_i "i", 100 + 6, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff7:i = table:i(gndx, giOn7)
  if OnOff7 == 1 then
  Acc = table:i(gndx, giAcc7)
  event_i "i", 100 + 7, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff8:i = table:i(gndx, giOn8)
  if OnOff8 == 1 then
  Acc = table:i(gndx, giAcc8)
  event_i "i", 100 + 8, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff9:i = table:i(gndx, giOn9)
  if OnOff9 == 1 then
  Acc = table:i(gndx, giAcc9)
  event_i "i", 100 + 9, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff10:i = table:i(gndx, giOn10)
  if OnOff10 == 1 then
  Acc = table:i(gndx, giAcc10)
  event_i "i", 100 + 10, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff11:i = table:i(gndx, giOn11)
  if OnOff11 == 1 then
  Acc = table:i(gndx, giAcc11)
  event_i "i", 100 + 11, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff12:i = table:i(gndx, giOn12)
  if OnOff12 == 1 then
  Acc = table:i(gndx, giAcc12)
  event_i "i", 100 + 12, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff13:i = table:i(gndx, giOn13)
  if OnOff13 == 1 then
  Acc = table:i(gndx, giAcc13)
  event_i "i", 100 + 13, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff14:i = table:i(gndx, giOn14)
  if OnOff14 == 1 then
  Acc = table:i(gndx, giAcc14)
  event_i "i", 100 + 14, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff15:i = table:i(gndx, giOn15)
  if OnOff15 == 1 then
  Acc = table:i(gndx, giAcc15)
  event_i "i", 100 + 15, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  OnOff16:i = table:i(gndx, giOn16)
  if OnOff16 == 1 then
  Acc = table:i(gndx, giAcc16)
  event_i "i", 100 + 16, 0, 0.001, 0.4 + (Acc * i(gAccLev))
  endif
  gndx = wrap:i(gndx + 1, 0, 16)
  turnoff
endin

instr 101                                             // bass drum
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act1"                         // turn on active light when note starts, turn it off when note ends

  p3 = 2 * i(gdur1)                                   // NOTE DURATION. SCALED USING GUI 'Decay' KNOB

  // sustain and body of the sound
  mul:k = transeg:k(0.2, p3 * 0.5, -15, 0.01, p3 * 0.5, 0, 0) // partial strengths multiplier used by gbuzz. decays from a sound with overtones to a sine tone.
  bend:k = transeg:k(0.5, 1.2, -4, 0, 1, 0, 0)        // slight pitch bend at the start of the note
  sig:a = gbuzz(0.5, 50 * octave(gtune1) * semitone(bend), 20, 1, mul, gcos) // gbuzz tone
  env:a = transeg:a(1, p3 - 0.004, -6, 0)             // amplitude envelope for sustain of the sound
  att:a = linseg:a(0, 0.004, 1)                       // soft attack
  sig = sig * env * att

  // hard, short attack of the sound
  env = linseg:a(1, 0.07, 0)                          // amplitude envelope (fast decay)
  cps:a = expsega(400, 0.07, 0.001, 1, 0.001)         // frequency of the attack sound. quickly glisses from 400 Hz to sub-audio
  imp:a = oscili:a(env, cps * octave(gtune1 * 0.25), gsine) // create attack sound

  mix:a = ((sig * 0.5) + (imp * 0.35)) * glevel1 * p4 * glevel // MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

  aL:a, aR:a pan2 mix, gpan1                          // pan the monophonic sound
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 102                                             // snare drum
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act2"                         // turn on active light when note starts, turn it off when note ends

  // sound consists of two sine tones, an octave apart and a noise signal
  frq:i = 342                                         // frequency of the tones
  NseDur:i = 0.3 * i(gdur2)                           // duration of the noise component
  PchDur:i = 0.1 * i(gdur2)                           // duration of the sine tones component
  p3 = NseDur                                         // p3 duration taken from noise component duration (alwats the longest component)

  // sine tones component
  env1:a = expseg:a(1, PchDur, 0.0001, p3 - PchDur, 0.0001) // amplitude envelope
  pitch1:a = oscili:a(1, frq * octave(gtune2), gsine) // sine tone 1
  pitch2:a = oscili:a(0.25, frq * 0.5 * octave(gtune2), gsine) // sine tone 2 (an octave lower)
  apitch:a = (pitch1 + pitch2) * 0.75                 // mix the two sine tones

  // noise component
  env2:a = expon:a(1, p3, 0.0005)                     // amplitude envelope
  anoise:a = noise(0.75, 0)                           // create some noise
  anoise = butbp(anoise, 10000 * octave(gtune2), 10000) // bandpass filter the noise signal
  anoise = buthp(anoise, 1000)                        // highpass filter the noise signal
  kcf:k = expseg:k(5000, 0.1, 3000, p3 - 0.2, 3000)   // cutoff frequency for a lowpass filter
  anoise = butlp(anoise, kcf)                         // lowpass filter the noise signal
  mix:a = ((apitch * env1) + (anoise * env2)) * glevel2 * p4 * glevel // MIX AUDIO SIGNALS AND SCALE ACCORDING TO GUI 'Level' CONTROL
  aL:a, aR:a pan2 mix, i(gpan2)                       // pan the monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 103                                             // open high hat
  xtratim 0.1
  Frq1:k = 296 * octave(gtune3)                       // frequencies of the 6 oscillators
  Frq2:k = 285 * octave(gtune3)
  Frq3:k = 365 * octave(gtune3)
  Frq4:k = 348 * octave(gtune3)
  Frq5:k = 420 * octave(gtune3)
  Frq6:k = 835 * octave(gtune3)
  p3 = 0.5 * i(gdur3)                                 // duration of the note

  // sound consists of 6 pulse oscillators mixed with a noise component
  // pitched element
  env:a = linseg:a(1, p3 - 0.05, 0.1, 0.05, 0)        // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                        // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)                      // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)               // mix the pulse oscillators
  mix = reson(mix, 5000 * octave(gtune3), 5000, 1)    // bandpass filter the mixture
  mix = buthp(mix, 5000)                              // highpass filter the sound...
  mix = buthp(mix, 5000)                              // ...and again
  mix = mix * env                                     // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                            // generate some white noise
  env = linseg:a(1, p3 - 0.05, 0.1, 0.05, 0)          // create an amplitude envelope
  kcf:k = expseg:k(20000, 0.7, 9000, p3 - 0.1, 9000)  // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                         // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                        // highpass filter the noise signal
  anoise = anoise * env                               // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * glevel3 * p4 * 0.55 * glevel
  aL:a, aR:a pan2 mix, gpan3                          // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send to outputs
  // kactive active p1+1    ;CHECK NUMBER OF ACTIVE INSTANCES OF CLOSED HIGH HAT INSTRUMENT
  // if kactive>0 then   ;IF HIGH-HAT CLOSED IS ACTIVE...
  // turnoff    ;TURN OFF THIS INSTRUMENT
  // endif
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act3"                         // turn on active light when note starts, turn it off when note ends
endin

instr 104                                             // closed high hat
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act4"                         // turn on active light when note starts, turn it off when note ends
  Frq1:k = 296 * octave(gtune4)                       // frequencies of the 6 oscillators
  Frq2:k = 285 * octave(gtune4)
  Frq3:k = 365 * octave(gtune4)
  Frq4:k = 348 * octave(gtune4)
  Frq5:k = 420 * octave(gtune4)
  Frq6:k = 835 * octave(gtune4)
  dur:i = 0.088 * i(gdur4)                            // duration of the note
  p3 = limit(dur, 0.1, 10)                            // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)

  iactive:i = active:i(p1 - 1)                        // sense activity of previous instrument (open high hat)
  if iactive > 0 then                                 // if 'open high hat' is active...
  turnoff2 p1 - 1, 0, 0                               // turn it off (closed high hat takes presidence)
  chnset goff, "Act3"                                 // turn off active light for open high hat
  endif

  // pitched element
  env:a = expsega(1, dur, 0.001, 1, 0.001)            // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                        // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)                      // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)               // mix the pulse oscillators
  mix = reson(mix, 5000 * octave(gtune4), 5000, 1)    // bandpass filter the mixture
  mix = buthp(mix, 5000)                              // highpass filter the sound...
  mix = buthp(mix, 5000)                              // ...and again
  mix = mix * env                                     // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                            // generate some white noise
  env = expsega(1, dur, 0.001, 1, 0.001)              // create an amplitude envelope
  kcf:k = expseg:k(20000, 0.7, 9000, dur - 0.1, 9000) // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                         // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                        // highpass filter the noise signal
  anoise = anoise * env                               // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * glevel4 * p4 * 0.55 * glevel
  aL:a, aR:a pan2 mix, gpan4                          // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send to outputs
endin

instr 105                                             // high tom
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act5"                         // turn on active light when note starts, turn it off when note ends
  frq:i = 200 * octave(i(gtune5))                     // frequency
  p3 = 0.5 * i(gdur5)                                 // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)             // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)          // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)              // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)                       // generate noise signal
  anoise = reson(anoise, 400 * octave(i(gtune5)), 800, 1) // bandpass filter the noise signal
  anoise = buthp(anoise, 100 * octave(i(gtune5)))     // highpass filter the nosie signal
  anoise = butlp(anoise, 1000 * octave(i(gtune5)))    // lowpass filter the noise signal
  anoise = anoise * EnvNse                            // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * glevel5 * p4 * glevel
  aL:a, aR:a pan2 mix, gpan5                          // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 106                                             // mid tom
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act6"                         // turn on active light when note starts, turn it off when note ends
  frq:i = 133 * octave(i(gtune6))                     // frequency
  p3 = 0.6 * i(gdur6)                                 // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)             // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)          // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)              // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)                       // generate noise signal
  anoise = reson(anoise, 400 * octave(i(gtune6)), 800, 1) // bandpass filter the noise signal
  anoise = buthp(anoise, 100 * octave(i(gtune6)))     // highpass filter the nosie signal
  anoise = butlp(anoise, 600 * octave(i(gtune6)))     // lowpass filter the noise signal
  anoise = anoise * EnvNse                            // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * glevel6 * p4 * glevel
  aL:a, aR:a pan2 mix, i(gpan6)                       // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 107                                             // low tom
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act7"                         // turn on active light when note starts, turn it off when note ends
  frq:i = 90 * octave(i(gtune7))                      // frequency
  p3 = 0.7 * i(gdur7)                                 // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)             // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)          // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)              // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)                       // generate noise signal
  anoise = reson(anoise, 40 * octave(gtune7), 800, 1) // bandpass filter the noise signal
  anoise = buthp(anoise, 100 * octave(i(gtune7)))     // highpass filter the nosie signal
  anoise = butlp(anoise, 600 * octave(i(gtune7)))     // lowpass filter the noise signal
  anoise = anoise * EnvNse                            // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * glevel7 * p4 * glevel
  aL:a, aR:a pan2 mix, i(gpan7)                       // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 108                                             // cymbal
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act8"                         // turn on active light when note starts, turn it off when note ends
  Frq1:k = 296 * octave(gtune8)                       // frequencies of the 6 oscillators
  Frq2:k = 285 * octave(gtune8)
  Frq3:k = 365 * octave(gtune8)
  Frq4:k = 348 * octave(gtune8)
  Frq5:k = 420 * octave(gtune8)
  Frq6:k = 835 * octave(gtune8)
  p3 = 2 * i(gdur8)                                   // duration of the note

  // sound consists of 6 pulse oscillators mixed with a noise component
  // pitched element
  env:a = expon:a(1, p3, 0.0001)                      // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                        // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)                      // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)               // mix the pulse oscillators
  mix = reson(mix, 5000 * octave(gtune8), 5000, 1)    // bandpass filter the mixture
  mix = buthp(mix, 10000)                             // highpass filter the sound
  mix = butlp(mix, 12000)                             // lowpass filter the sound...
  mix = butlp(mix, 12000)                             // and again...
  mix = mix * env                                     // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                            // generate some white noise
  env = expsega(1, 0.3, 0.07, p3 - 0.1, 0.00001)      // create an amplitude envelope
  kcf:k = expseg:k(14000, 0.7, 7000, p3 - 0.1, 5000)  // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                         // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                        // highpass filter the noise signal
  anoise = anoise * env                               // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * glevel8 * p4 * 0.85 * glevel
  aL:a, aR:a pan2 mix, i(gpan8)                       // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send to outputs
endin

instr 109                                             // rim shot
  xtratim 0.1
  TR808RimShot:i = ftgenonce(0, 0, 1024, 10, 0.971, 0.269, 0.041, 0.054, 0.011, 0.013, 0.08, 0.0065, 0.005, 0.004, 0.003, 0.003, 0.002, 0.002, 0.002, 0.002, 0.002, 0.001, 0.001, 0.001, 0.001, 0.001, 0.002, 0.001, 0.001) // waveform for TR808 rimshot
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act9"                         // turn on active light when note starts, turn it off when note ends
  dur:i = 0.027 * i(gdur9)                            // note duration
  p3 = limit(dur, 0.1, 10)                            // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)

  // ring
  env1:a = expsega(1, dur, 0.001, 1, 0.001)           // amplitude envelope for sustain element of sound
  frq1:i = 1700 * octave(i(gtune9))                   // frequency of sustain element of sound
  ring:a = oscili:a(1, frq1, TR808RimShot, 0)         // create sustain element of sound
  ring = butbp(ring, frq1, frq1 * 8)
  ring = ring * (env1 - 0.001) * 0.5                  // apply amplitude envelope

  // noise
  anoise:a = noise(1, 0)                              // create a noise signal
  env2:a = expsega(1, 0.002, 0.8, 0.005, 0.5, dur - 0.002 - 0.005, 0.0001, 1, 0.0001) // create amplitude envelope
  anoise = buthp(anoise, 800)                         // highpass filter the noise sound
  kcf:k = expseg:k(4000, p3, 20)                      // cutoff frequency function for lowpass filter
  anoise = butlp(anoise, kcf)                         // lowpass filter the sound
  anoise = anoise * (env2 - 0.001)                    // apply envelope to noise signal

  // mix
  mix:a = (ring + anoise) * glevel9 * p4 * 0.8 * glevel
  aL:a, aR:a pan2 mix, gpan9                          // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send to outputs
endin

instr 110                                             // claves
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act10"                        // turn on active light when note starts, turn it off when note ends
  frq:i = 2500 * octave(i(gtune10))                   // frequency of oscillator
  dur:i = 0.045 * i(gdur10)                           // duration of the note
  p3 = limit(dur, 0.1, 10)                            // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)
  env:a = expsega(1, dur, 0.001, 1, 0.001)            // amplitude envelope
  afmod:a = expsega(3, 0.00005, 1, 1, 1)              // frequency modulation envelope. gives the sound a little more attack.
  sig:a = oscili:a(-(env - 0.001), frq * afmod, gsine, 0) // audio oscillator
  sig = sig * 0.4 * glevel10 * p4 * glevel            // rescale amplitude
  aL:a, aR:a pan2 sig, gpan10                         // pan monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 111                                             // cowbell
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act11"                        // turn on active light when note starts, turn it off when note ends
  frq1:i = 562 * octave(i(gtune11))                   // frequencies of the two oscillators
  frq2:i = 845 * octave(i(gtune11))
  ipw:i = 0.5                                         // pulse width of the oscillator
  dur:i = 0.7                                         // note duration
  shp:i = -30
  dur = 0.7                                           // note duration
  p3 = dur * i(gdur11)                                // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)
  shape:i = -30                                       // shape of the curves in the amplitude envelope
  env1:k = transeg:k(1, p3 * 0.3, shape, 0.2, p3 * 0.7, shape, 0.2) // first amplitude envelope - principally the attack of the note
  env2:k = expon:k(1, p3, 0.0005)                     // second amplitude envelope - the sustain portion of the note
  env:k = env1 * env2                                 // combine the two envelopes
  type:i = 2                                          // waveform for VCO2 (2=pulse)
  a1:a = vco2(0.65, frq1, type, ipw)                  // create the two oscillators
  a2:a = vco2(0.65, frq2, type, ipw)
  mix:a = a1 + a2                                     // mix the two oscillators
  LPF2:i = 10000                                      // lowpass filter resting frequency
  kcf:k = expseg:k(12000, 0.07, LPF2, 1, LPF2)        // lowpass filter cutoff frequency envelope
  lpf:a = butlp(mix, kcf)                             // lowpass filter the mix of the two oscillators (create a new signal)
  abpf:a = reson(mix, frq2, 25)                       // bandpass filter the mix of the two oscillators (create a new signal)
  mix = dcblock2((abpf * 0.06 * env1) + (lpf * 0.5) + (mix * 0.9)) // mix all signals and block DC offset
  mix = buthp(mix, 700)                               // highpass filter the mix of all signals
  mix = mix * 0.07 * env * p4 * glevel11 * glevel     // rescale amplitude
  aL:a, aR:a pan2 mix, i(gpan11)                      // pan the monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 112                                             // clap
  // ;xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act12"                        // turn on active light when note starts, turn it off when note ends
  TimGap:i = 0.01                                     // gap between events during attack portion of clap
  dur1:i = 0.02                                       // during of the three initial 'claps'
  dur2:i = 2 * i(gdur12)                              // duration of the fourth, main, clap
  dens:i = 8000                                       // density of the noise signal used to form the claps
  amp1:i = 0.5                                        // amplitude of audio before bandpass filter in output
  amp2:i = 1                                          // amplitude of audio after bandpass filter in output
  if frac(p1) == 0 then                               // if this is the initial note (p1 will be an integer)
  // del.  dur  env.shape
  event_i "i", p1 + 0.1, 0, dur1, p4                  // call this instrument 4 times. add a fraction onto p1 to be able to differentiate these subsequent notes
  event_i "i", p1 + 0.1, TimGap, dur1, p4
  event_i "i", p1 + 0.1, TimGap * 2, dur1, p4
  event_i "i", p1 + 0.1, TimGap * 3, dur2, p4
  else
  env:k = transeg:k(1, p3, -25, 0)                    // amplitude envelope
  amp:i = random:i(0.7, 1)                            // slight randomisation of amplitude
  anoise:a = dust2:a(env * amp, dens)                 // create noise signal

  iBPF:i = 1100 * octave(i(gtune12))                  // frequency of the bandpass filter
  ibw:i = 2000 * octave(i(gtune12))                   // bandwidth of the bandpass filter
  HPF:i = 1000                                        // frequency of a highpass filter
  LPF:i = 1                                           // scaler for frequency of a lowpass filter
  kcf:k = expseg:k(8000, 0.07, 1700, 1, 800, 2, 500, 1, 500) // create cutoff frequency envelope
  sig:a = butlp(anoise, kcf * LPF)                    // lowpass filter the sound
  sig = buthp(sig, HPF)                               // highpass filter the sound
  res:a = reson(sig, iBPF, ibw, 1)                    // bandpass filter the sound (create a new signal)
  sig = dcblock2((sig * amp1) + (res * amp2))         // mix bandpass filtered and non-bandpass filtered sound elements
  sig = sig * p4 * i(glevel12) * 1.75 * glevel        // scale amplitude
  aL:a, aR:a pan2 sig, i(gpan12)                      // pan monophonic signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
  endif
endin

instr 113                                             // maraca
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act13"                        // turn on active light when note starts, turn it off when note ends
  dur:i = 0.07 * i(gdur13)                            // duration 3
  p3 = limit(dur, 0.1, 10)                            // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)
  HPF:i = limit:i(6000 * octave(i(gtune13)), 20, sr / 2) // highpass filter frequency
  LPF:i = limit:i(12000 * octave(i(gtune13)), 20, sr / 3) // lowpass filter frequency. (limit maximum to prevent out of range values)
  // amplitude envelope
  BP1:i = 0.4                                         // break-point 1
  Dur1:i = 0.014 * i(gdur13)                          // duration 1
  BP2:i = 1                                           // breakpoint 2
  Dur2:i = 0.01 * i(gdur13)                           // duration 2
  BP3:i = 0.05                                        // breakpoint 3
  p3 = limit(dur, 0.1, 10)                            // limit the minimum duration of the note (very short notes can result in the indicator light on-off note being TO0 short)
  env:a = expsega(BP1, Dur1, BP2, Dur2, BP3)          // create amplitude envelope
  anoise:a = noise(0.75, 0)                           // create a noise signal
  anoise = buthp(anoise, HPF)                         // highpass filter the sound
  anoise = butlp(anoise, LPF)                         // lowpass filter the sound
  anoise = anoise * env * p4 * glevel13 * glevel      // scale the amplitude
  aL:a, aR:a pan2 anoise, i(gpan13)                   // pan the monoponic signal
  outs aL * 4.7, aR * 4.7                             // send audio to outputs
endin

instr 114                                             // high conga
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act14"                        // turn on active light when note starts, turn it off when note ends
  ifrq:i = 420 * octave(i(gtune14))                   // frequency of note
  p3 = 0.22 * i(gdur14)                               // duration of note
  env:a = transeg:a(0.7, 1 / ifrq, 1, 1, p3, -6, 0.001) // amplitude envelope
  afrq:a = expsega(ifrq * 3, 0.25 / ifrq, ifrq, 1, ifrq) // frequency envelope (create a sharper attack)
  sig:a = oscili:a(-env * 0.25, afrq, gsine)          // create the audio oscillator
  sig = sig * p4 * glevel14 * glevel                  // scale the amplitude
  aL:a, aR:a pan2 sig, gpan14                         // pan the monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to the outputs
endin

instr 115                                             // mid conga
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act15"                        // turn on active light when note starts, turn it off when note ends
  ifrq:i = 310 * octave(i(gtune15))                   // frequency of note
  p3 = 0.33 * i(gdur15)                               // duration of note
  env:a = transeg:a(0.7, 1 / ifrq, 1, 1, p3, -6, 0.001) // amplitude envelope
  afrq:a = expsega(ifrq * 3, 0.25 / ifrq, ifrq, 1, ifrq) // frequency envelope (create a sharper attack)
  sig:a = oscili:a(-env * 0.25, afrq, gsine)          // create the audio oscillator
  sig = sig * p4 * glevel15 * glevel                  // scale the amplitude
  aL:a, aR:a pan2 sig, gpan15                         // pan the monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to the outputs
endin

instr 116                                             // low conga
  xtratim 0.1
  krelease:k = release()                              // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act16"                        // turn on active light when note starts, turn it off when note ends
  ifrq:i = 227 * octave(i(gtune16))                   // frequency of note
  p3 = 0.41 * i(gdur16)                               // duration of note
  env:a = transeg:a(0.7, 1 / ifrq, 1, 1, p3, -6, 0.001) // amplitude envelope
  afrq:a = expsega(ifrq * 3, 0.25 / ifrq, ifrq, 1, ifrq) // frequency envelope (create a sharper attack)
  sig:a = oscili:a(-env * 0.25, afrq, gsine)          // create the audio oscillator
  sig = sig * p4 * glevel16 * glevel                  // scale the amplitude
  aL:a, aR:a pan2 sig, gpan16                         // pan the monophonic audio signal
  outs aL * 4.7, aR * 4.7                             // send audio to the outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
