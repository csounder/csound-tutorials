<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-file-players-modern.csd: soundin, diskin, diskin2
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FLTK INTERFACE CODE
// LABEL                    | WIDTH | HEIGHT | X | Y

// ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        // On/Off

// VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

// SLIDERS                    MIN | MAX | EXP | TYPE | DISP       | WIDTH | HEIGHT | X | Y
gkspeed   init      1                        // Speed, -3 to 3
gkinskip  init      0                        // In skip, 0 to 1
gkgain    init      0.7                      // Output Gain, 0 to 1
// COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT |  X  | Y | OPCODE
gksfile   init      1                        // Sound File, 1 to 2
// TEXT BOXES                   TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

// BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | DUR
gkopcode  init      2
gklooping init      1
gkwsize   init      2
// GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

// TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

// SET_INITIAL_VALUES  VALUE | HANDLE

// INSTRUCTIONS AND INFO PANEL
// TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// END OF FLTK INTERFACE CODE

          instr     1
          if gkOnOff==0 then                 // IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                            // TURN THIS INSTRUMENT OFF
          endif                              // END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.02           // PORTAMENTO TIME IS DEFINED AS A FUNCTION THAT RAMPS UP QUICKLY FROM ZERO TO A HELD VALUE
kspeed    portk     gkspeed, kporttime       // APPLY PORTAMENTO SMOOTHING TO CHANGES OF THE FLTK SLIDER VARIABLE
iwsizetab ftgenonce 0, 0, 4, -2, 1, 2, 4, 8  // A FUNCTION TABLE THAT STORE THE LIST OF WINDOW SIZE VALUES
ktrig     changed   gkinskip, gklooping, gkwsize, gksfile // GENERATE A '1' IF INPUT ARG. CHANGES
          if ktrig==1 then                   // IF I-RATE VARIABLE SLIDERS HAS BEEN CHANGED...
          reinit    UPDATE                   // ...REINITIALISE FROM LABEL 'UPDATE'
          endif                              // END OF CONDITIONAL BRANCH
UPDATE:                                      // LABEL, REINITIALISATION BEGINS FROM HERE
          if i(gksfile)==1 then              // IF SOUND FILE OPTION 1 IS CHOSEN...
Sfile     =         "808loopMono.wav"        // CREATE STRING VARIABLE FOR FILE NAME. (ENABLES EASY SWITCHING OF FILE)
          else                               // I.E. IF SOUND FILE OPTION 2 IS CHOSEN...
Sfile     =         "AndItsAll.wav"          // CREATE STRING VARIABLE FOR FILE NAME. (ENABLES EASY SWITCHING OF FILE)
          endif                              // END OF CONDITIONAL BRANCH
ilen      filelen   Sfile                    // DERIVE FILE DURATION IN SECONDS
iwsize    tablei    i(gkwsize), iwsizetab    // READ THE REQUIRED WINDOW SIZE FROM THE FUNCTION TABLE 'iwsizetab'
          if gkopcode==0 then                // IF FIRST OPTION BUTTON SELECTED...
asig      soundin   Sfile, i(gkinskip)*ilen  // CREATE STEREO AUDIO BY READING FILE FROM DISK USING soundin
          elseif gkopcode==1 then            // IF SECOND OPTION BUTTON SELECTED...
asig      diskin    Sfile, kspeed, i(gkinskip)*ilen, i(gklooping) // CREATE STEREO AUDIO BY READING FILE FROM DISK USING diskin
          else                               // IF THIRD OPTION BUTTON SELECTED...
asig      diskin2   Sfile, kspeed, i(gkinskip)*ilen, i(gklooping), 0, iwsize // CREATE STEREO AUDIO BY READING FILE FROM DISK USING diskin2
          endif                              // END OF CONDITIONAL BRANCH
rireturn:                                    // RETURN FROM REINITIALISATION PASS
          outall    asig*gkgain              // SEND STEREO AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
