<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bowed-modes-modern.csd: Bow a Tubular Bell
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// insno nstrnum "MIDIBowedModes"
// massign 1,insno
// FLTK INTERFACE CODE
// LABEL        | WIDTH | HEIGHT | X | Y

// COLOUR SCHEME DEFINED USING MACROS TO FACILITATE EASIER EDITING OF COLOURS

// BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

insno     nstrnum   "UpdateLabel"                       // DERIVE NUMBER OF NAMED INSTRUMENT
// COUNTERS     MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gksound   init      9                                   // Mode filters: Sound, 1 to 27
// TEXT BOXES        TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// VALUE_DISPLAY_BOXES   WIDTH | HEIGHT | X | Y

// SLIDERS       MIN  |  MAX  | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X | Y
gkImpAmp  init      0                                   // Impulse: Amplitude, 0 to 0.004
gkJitDep  init      0.4                                 // Impulse: Jitter amplitude, 0 to 5
gkJitRte  init      3                                   // Impulse: Jitter rate, 0.01 to 20
gkHPF     init      20                                  // , 20 to 20000
gkLPF     init      20000                               // Impulse: HPF/LPF, 20 to 20000
gkbase    init      200                                 // Mode filters: Base frequency, 20 to 20000
gkQ       init      600                                 // Mode filters: Q, 50 to 10000
// SET_INITIAL_VALUES  VALUE | HANDLE

// INSTRUCTIONS AND INFO PANEL
// TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// END OF FLTK INTERFACE CODE

// FUNCTION TABLES STORING MODAL FREQUENCY RATIOS
// single
girtos1   ftgen     0, 0, 2, -2, 1, 1
// dahina
girtos2   ftgen     0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02
// banyan
girtos3   ftgen     0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63
// xylophone
girtos4   ftgen     0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147
// tibetan bowl (180mm)
girtos5   ftgen     0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99
// spinel sphere with diameter of 3.6675mm
girtos6   ftgen     0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, \
                      1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, \
                      2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, \
                      2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, \
                      2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043
// pot lid
girtos7   ftgen     0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15
// red cedar wood plate
girtos8   ftgen     0, 0, -4, -2, 1, 1.47, 2.09, 2.56
// tubular bell
girtos9   ftgen     0, 0, -10, -2, 272/437, 538/437, 874/437, 1281/437, 1755/437, 2264/437, 2813/437, 3389/437, 4822/437, 5255/437
// redwood wood plate
girtos10  ftgen     0, 0, -4, -2, 1, 1.47, 2.11, 2.57
// douglas fir wood plate
girtos11  ftgen     0, 0, -4, -2, 1, 1.42, 2.11, 2.47
// uniform wooden bar
girtos12  ftgen     0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12
// uniform aluminum bar
girtos13  ftgen     0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680
// vibraphone 1
girtos14  ftgen     0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642
// vibraphone 2
girtos15  ftgen     0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440
// Chalandi plates
girtos16  ftgen     0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935
// tibetan bowl (152 mm)
girtos17  ftgen     0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027
// tibetan bowl (140 mm)
girtos18  ftgen     0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409
// wine glass
girtos19  ftgen     0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38
// small handbell
girtos20  ftgen     0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, \
                      2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, \
                      4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, \
                      5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, \
                      7.3188262195122, 7.5551829268293
// albert clock bell belfast
girtos21  ftgen     0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, \
                      1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, \
                      0.809697, 2.391301, 0.254098, 1.901476, 2.366563
// wood block
girtos22  ftgen     0, 0, 4, -2, 915/915, 1540/915, 1863/915, 3112/915
// harmonic 10
girtos23  ftgen     0, 0, -10, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
// harmonic 20
girtos24  ftgen     0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20
// harmonic 30
girtos25  ftgen     0, 0, -30, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30
// harmonic odd 10
girtos26  ftgen     0, 0, -10, -2, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19
// harmonic odd 20
girtos27  ftgen     0, 0, -20, -2, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39
          seed      0                                   // RANDOM NUMBER GENERATORS SEEDED FROM THE SYSTEM CLOCK
gasend    init      0                                   // INITIALISE THE GLOBAL AUDIO SEND VARIABLE
gisine    ftgen     0, 0, 4096, 10, 1                   // A SINE WAVE
// initc7 1,1,1
// ctrlinit 1, 1, 127
giNoteActive ftgen     0, 0, 128, 2, 0

// UDOS
          opcode    SineVoice, a, kkkiiii
kfreq, kjitdep, kjitrte, icount, invoices, irtos, isfn xin
amix      =         0                                   // INITIALISE AUDIO MIX VARIABLE (MIXTURE OF ALL SINE WAVE OSCILLATORS)
a1        =         0                                   // 
kjit      gaussi    kjitdep, 1, kjitrte                 // JITTER FUNCTION (SEMITONE DEVIATION)
irto      table     icount, irtos                       // READ THE FREQUENCY RATIO FOR THIS OSCILLATOR FROM THE APPROPRIATE RATIOS TABLE
a1        oscili    1, semitone(kjit)*kfreq*irto, isfn  // CREATE THE OSCILLATOR
icount    =         icount+1                            // INCREMENT COUNTER
          if icount<invoices then                       // IF NOT ALL REQUIRED OSCILLATORS HAVE BEEN CREATED YET...
amix      SineVoice kfreq, kjitdep, kjitrte, icount, invoices, irtos, isfn // CALL THE UDO AGAIN, WITH THE INCREMENTED COUNTER
          endif
          xout      amix + a1                           // SEND MIX OF ALL OSCILLATORS BACK THE THE UDO OUTPUT
          endop
          opcode    ModeVoice, a, akkiii                // MODE UDO (K-RATE BASE FREQUENCY) - USED FOR NON-MIDI MODE
ain, kfreq, kq, icount, inmodes, irtos xin              // NAME INPUT VARIABLES
amix      =         0                                   // INITIALISE AUDIO MIX VARIABLE (MIXTURE OF ALL MODE FILTERS)
a1        =         0                                   // INITIALISE AUDIO FOR THE MODE FILTER IN THIS ITERATION OF THE UDO IONLY NEEDED INCASE
irto      table     icount, irtos                       // READ FREQUENCY RATIO FOR CURRENT MODE ACCORDING TO ITERATION COUNTER
kThisFreq =         kfreq * irto                        // DERIVE MODAL FREQUENCY FROM PRODUCT OF RATIO AND BASE FREQUENCY
          if sr/kThisFreq>=3.1415927 then
a1        mode      ain, kThisFreq, kq                  // CREATE MODE SIGNAL
icount    =         icount + 1                          // INCREMENT COUNTER IN PREPARTION FOR NEXT MODE
          if icount < inmodes then                      // IF ALL THE MODES IN THIS CURRENT INSTRUMENT HAVE NOT YET BEEN CREATED...
amix      ModeVoice ain, kfreq, kq, icount, inmodes, irtos // ...CALL modemodule UDO AGAIN WITH INCREMENTED COUNTER
          endif                                         // END OF CONDITIONAL BRANCHING
          endif
          xout      amix+a1                             // SEND ALL AUDIO BACK TO CALLER INSTRUMENT
          endop                                         // END OF UDO

// INSTRUMENTS
          instr     1                                   // MIDI TRIGGERED INSTRUMENT
ibase     =         cpsmidinn(p4)                       // READ IN MIDI NOTE NUMBER AS A CPS VALUE
ivel      =         1*p5/127                            // READ IN MIDI NOTE VELOCITY AS A VALUE WITHIN THE RANGE 0 TO 1
inum      =         p4                                  // READ IN MIDI NOTE NUMBER AS AN INTEGER (USED FOR CREATE A TABLE OF ACTIVE NOTES FLAGS)
krelease  release                                       // NOTE RELEASE FLAG (0 = NOTE HELD, 1 = NOTE RELEASED)
          tablew    1-krelease, inum, giNoteActive      // WRITE NOTE RELEASE FLAG TO TABLE AT THE LOCATION CORRESPONDING TO NOTE NUMBER
          event_i   "i", "BowedModesMIDI", 0, 3600, ibase, ivel, inum // CALL 'BowedModesMIDI' INSTRUMENT WITH THE APPROPROPRIATE P-FIELDS
          endin

          instr     InitMIDI                            // INITIALISE MIDI CONTROLLER (WORKAROUND FOR THE FACT THAT initc7 WON'T WORK PROPERLY IN THE HEADER WITH THE VIRTUAL MIDI DEVICE. THIS INSTRUMENT WILL NOT NEEDED WHEN HARDWARE MIDI IS USED.)
          endin

          instr     BowedModesMIDI                      // MIDI NOTE TRIGGERED BOWED MODES
ktime     timeinsts                                     // TIME ELAPSED OF THIS NOTE. THIS IS USED TO PREVENT PREMATURE SWITCHING OF OF THE NOTE IN THE SUBSEQUENT CODE
          xtratim   0.1
ibase     =         p4                                  // BASE FREQUENCY READ FROM p4
ivel      =         p5                                  // NOTE VELOCITY
inum      =         p6                                  // NOTE NUMBER
kactive   table     p6, giNoteActive                    // CHECK WHETHER THE MIDI KEY CORRESPONDING TO THIS NOTE IS BEING HELD OR HAS BEEN RELEASED (1 = HELD, 0 = RELEASED). THIS VALUE WILL BE USED TO CONTROL WHETHER THE IMPULSE SCOUND SHOULD BE ACTIVE OR NOT.
icount    =         0                                   // COUNTER TO COUNT ITERATIONS FOR RECURSIVE UDOS FOR SINE OSCILLATORS AND MODE FILTERS (STARTS AT ZERO)
irtos     =         girtos1 + i(gksound) - 1            // DERIVE ACTUAL FUNCTION TABLE NUMBER FOR RATIOS ACCORDING TO 'Sound' CHOSEN
invoices  =         ftlen(irtos)                        // DERIVE THE NUMBER OF VOICES NEEDED FOR THE 'Sound' CHOSEN
kctrl1    init      1                                   // controller 1, 0 to 1
kactive   port      kactive, 0.05                       // SMOOTH NOTE ACTIVE ON/OFF SWITCHING
kenv      linseg    0, (1-ivel)+0.01, ivel              // CREATE AN AMPLITUDE ENVELOPE FOR THE IMPULSE SOUND. IMPULSE SOUND WILL BE VELOCITY SENSITIVE AND THE ATTACK TIME OF THIS ENVELOPE WILL BE PROPORTIONATE TO THE NOTE VELOCITY ALSO.
aSineMix  SineVoice ibase, gkJitDep, gkJitRte, icount, invoices, irtos, gisine // CALL SINE OSCILLATOR UDO (IT WILL BE RECURSIVELY RECALLED WITHIN THE UDO THE APPROPRIATE NUMBER OF TIMES ACCORDING TO invoices)
aSineMix  =         aSineMix*0.002*kactive*kenv*kctrl1  // SCALE THE MIXTURE OF SINES AUDIO SIGNAL
aSineMix  buthp     aSineMix, gkHPF
aSineMix  butlp     aSineMix, gkLPF
amodes    ModeVoice aSineMix, ibase, gkQ, icount, invoices, irtos // CALL SINE OSCILLATOR UDO (IT WILL BE RECURSIVELY RECALLED WITHIN THE UDO THE APPROPRIATE NUMBER OF TIMES ACCORDING TO invoices)
amodes    =         amodes/(invoices*5)                 // SCALE THE AMPLITUDE OF THE SOUND ACCORDING TO THE NUMBER OF MODES IN THE CHOSEN ALGORITHM
krms      rms       amodes                              // TRACK THE AMPLITUDE OF THE SOUND AS AN RMS VALUE
          if krms<0.001&&ktime>0.1 then                 // 
          turnoff
          endif
          outall    amodes                              // SEND MODE FILTERS OUTPUT MIXTURE TO OUTPUT AND RESCALE ACCORDING TO THE NUMBER OF MODES USED
          endin

          instr     BowedModes
ktrig     changed   gksound                             // IF 'Sound' COUNTER IS CHANGED GENERATE A MOMENTARY '1' (OTHERWISE OUTPUT ZERO)
          if ktrig==1 then                              // IF 'Sound' COUNTER HAS BEEN CHANGED...
          reinit    UPDATE                              // BEGIN A REINIT PASS FORM LABEL 'UPDATE' (AND RESTART SINE WAVE OSCILLATORS AND MODE FILTERS ACCORDING TO THE NEW RATIOS TABLE)
          endif
UPDATE:                                                 // A LABEL. BEGIN REINIT. PASS FROM HERE
icount    =         0                                   // COUNTER TO COUNT ITERATIONS FOR RECURSIVE UDOS FOR SINE OSCILLATORS AND MODE FILTERS (STARTS AT ZERO)
irtos     =         girtos1 + i(gksound) - 1            // DERIVE ACTUAL FUNCTION TABLE NUMBER FOR RATIOS ACCORDING TO 'Sound' CHOSEN
invoices  =         ftlen(irtos)                        // DERIVE THE NUMBER OF VOICES NEEDED FOR THE 'Sound' CHOSEN
aSineMix  SineVoice gkbase, gkJitDep, gkJitRte, icount, invoices, irtos, gisine // CALL SINE OSCILLATOR UDO (IT WILL BE RECURSIVELY RECALLED WITHIN THE UDO THE APPROPRIATE NUMBER OF TIMES ACCORDING TO invoices)
aSineMix  =         aSineMix*gkImpAmp                   // SCALE THE MIXTURE OF SINES AUDIO SIGNAL BY THE VALUE FROM FLTK SLIDER
aSineMix  buthp     aSineMix, gkHPF
aSineMix  butlp     aSineMix, gkLPF
amodes    ModeVoice aSineMix, gkbase, gkQ, icount, invoices, irtos // CALL SINE OSCILLATOR UDO (IT WILL BE RECURSIVELY RECALLED WITHIN THE UDO THE APPROPRIATE NUMBER OF TIMES ACCORDING TO invoices)
          outall    amodes/invoices                     // SEND MODE FILTERS OUTPUT MIXTURE TO OUTPUT AND RESCALE ACCORDING TO THE NUMBER OF MODES USED
          rireturn
          endin

          instr     UpdateLabel
          if i(gksound)==1 then                         // IF 'Sound' COUNTER IS '1'...

          elseif i(gksound)==2 then

          elseif i(gksound)==3 then

          elseif i(gksound)==4 then

          elseif i(gksound)==5 then

          elseif i(gksound)==6 then

          elseif i(gksound)==7 then

          elseif i(gksound)==8 then

          elseif i(gksound)==9 then

          elseif i(gksound)==10 then

          elseif i(gksound)==11 then

          elseif i(gksound)==12 then

          elseif i(gksound)==13 then

          elseif i(gksound)==14 then

          elseif i(gksound)==15 then

          elseif i(gksound)==16 then

          elseif i(gksound)==17 then

          elseif i(gksound)==18 then

          elseif i(gksound)==19 then

          elseif i(gksound)==20 then

          elseif i(gksound)==21 then

          elseif i(gksound)==22 then

          elseif i(gksound)==23 then

          elseif i(gksound)==24 then

          elseif i(gksound)==25 then

          elseif i(gksound)==26 then

          elseif i(gksound)==27 then

          endif
          endin
</CsInstruments>
<CsScore>
i "InitMIDI"    0.1 0  // INITIALISE MIDI CONTROLLER *SHORTLY AFTER* PERFORMANCE BEGINS
i "BowedModes"  0   14
i "UpdateLabel" 0   0

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
