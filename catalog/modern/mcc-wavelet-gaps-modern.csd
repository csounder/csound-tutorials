<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-wavelet-gaps-modern.csd: Gaps Between the Wavelets
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FLTK INTERFACE CODE

// LABEL            | WIDTH | HEIGHT | X | Y

// SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                             // On/Off

// COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknwavelets init      1                           // N.Wavelets, 1 to 100
gkmode    init      0                             // Mode, 0 to 1

// VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

// SLIDERS      MIN   | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X | Y
gkgap     init      0.02                          // Gap (+0.001), 0.001 to 100
gkspeed   init      1                             // Speed/Pitch, 0.1 to 2

// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkinput   init      0

// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// INSTRUCTIONS AND INFO PANEL

// TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// THE INPUT SOUND FILES
gifile1   ftgen     0, 0, 0, 1, "ClassicalGuitar.wav", 0, 0, 1
gifile2   ftgen     0, 0, 0, 1, "SynthPad.wav", 0, 0, 1
gifile3   ftgen     0, 0, 0, 1, "AndItsAll.wav", 0, 0, 1
gifile4   ftgen     0, 0, 0, 1, "loop.wav", 0, 0, 1
gifile5   ftgen     0, 0, 0, 1, "Songpan.wav", 0, 0, 1

          opcode    WaveletGapper, a, ikkkk
ifn, knwavelets, kgap, kmode, kspeed xin          // READ IN INPUT ARGUMENTS
          setksmps  1                             // SET ksmps TO 1 SAMPLE (kr = sr). WE WILL CONVERT THE AUDIO RATE SIGNAL TO K-RATE BUT WE DON'T WANT TO LOSE ANY DATA.
icount    init      0                             // COUNTER USED TO COUNT THE NUMBERS OF WAVELETS IN A TRAINLET
ktime     init      0                             // TIME FOR THIS GAP (INITIALLY NO GAP)
ksig      init      0                             // K-RATE VERSION OF THE AUDIO SIGNAL
ktrig     trigger   ksig, 0, 2                    // SENSE IF THE AUDIO SIGNAL (K-RATE VERSION) HAS CROSSED ZERO IN EITHER DIRECTION
          if ktrig==1 then                        // IF A TRIGGER HAS BEEN GENERATED (BECAUSE OF A ZERO CROSSING)...
          reinit    gap                           // BEGIN A REINITIALISATION PASS FROM LABEL: 'gap'
          endif                                   // 
gap:                                              // LABEL CALLED 'gap'
icount    wrap      icount+1, 0, i(knwavelets)+1  // COUNTER FOR THE REQUIRED NUMBER OF WAVELETS INCREMENTED
          if icount==0 then                       // IF WE ARE AT THE END OF A WAVELET TRAIN (COUNTER HAS *JUST* WRAPPED AROUND TO ZERO)...
          if i(kmode)==0 then                     // ...IF MODE 1 (FIXED GAP DURATION) HAS BEEN CHOSEN...
          timout    0, i(kgap), skip              // SUSPEND PERFORMANCE FOR A FIXED GAP DURATION
          else                                    // OTHERWISE (A GAP TIME DEPENDENT UPON THE WAVELET DURATION WILL BE CHOSEN)
          timout    0, (i(ktime)*i(knwavelets)*i(kgap))/i(kspeed), skip // SUSPEND PERFORMANCE FOR A DURATION RELATIVE TO DURATION OF WAVELET, SPEED AND NUMBER OF WAVELETS IN A TRAIN
          endif
          endif
ktime     timeinsts                               // START TIMER
          rireturn
asig      flooper   1, kspeed, 0, ftlen(ifn)/sr, 0, ifn // PLAY AUDIO IN A LOOP
ksig      downsamp  asig                          // CREATE K-RATE VERSION OF THE AUDIO
skip:
          xout      asig                          // SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1
          if gkOnOff==0 then                      // IF ON/OFF SWITCH IS OFF...
          turnoff                                 // TURN THIS INSTRUMENT OFF
          endif
ktrig     changed   gkinput                       // IF INPUT SELECTOR HAS BEEN CHANGED GENERATE A TRIGGER
          if ktrig==1 then                        // IF TRIGGER HAS BEEN GENERATED...
          reinit    UPDATE                        // ...BEGIN A REINITIALISATION PASS FROM THE GIVEN LABEL
          endif
UPDATE:                                           // LABEL CALLED 'UPDATE'
aout      WaveletGapper gifile1+i(gkinput), gknwavelets, gkgap-0.001, gkmode, gkspeed // CALL THE UDO
          rireturn
          outs      (aout/4)*5.9, (aout/4)*5.9    // SEND AUDIO TO OUTPUTS, ATTENUATE SLIGHTLY.
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
