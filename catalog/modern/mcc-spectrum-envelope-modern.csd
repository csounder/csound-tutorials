<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-spectrum-envelope-modern.csd: One Curve for Many Partials
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FLTK INTERFACE CODE

// LABEL                          | WIDTH | HEIGHT | X | Y

// VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

// SLIDERS                   MIN  | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkfrq     init      50                                       // Oscillator Frequency, 20 to 5000
gkamp     init      0.1                                      // Oscillator Amplitude, 0 to 1

// TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

// SLIDERS                   MIN  | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X | Y
gkphase   init      0                                        // Envelope Phase, -1 to 2
gkshape   init      2                                        // Envelope Shape, 0.001 to 20

// TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// SWITCHES                                       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkFLTKUpdate init      1                                     // Update

ix        =         15
gk1       init      0
ix        =         ix +8
gk2       init      0
ix        =         ix +8
gk3       init      0
ix        =         ix +8
gk4       init      0
ix        =         ix +8
gk5       init      0
ix        =         ix +8
gk6       init      0
ix        =         ix +8
gk7       init      0
ix        =         ix +8
gk8       init      0
ix        =         ix +8
gk9       init      0
ix        =         ix +8
gk10      init      0
ix        =         ix +8
gk11      init      0
ix        =         ix +8
gk12      init      0
ix        =         ix +8
gk13      init      0
ix        =         ix +8
gk14      init      0
ix        =         ix +8
gk15      init      0
ix        =         ix +8
gk16      init      0
ix        =         ix +8
gk17      init      0
ix        =         ix +8
gk18      init      0
ix        =         ix +8
gk19      init      0
ix        =         ix +8
gk20      init      0
ix        =         ix +8
gk21      init      0
ix        =         ix +8
gk22      init      0
ix        =         ix +8
gk23      init      0
ix        =         ix +8
gk24      init      0
ix        =         ix +8
gk25      init      0
ix        =         ix +8
gk26      init      0
ix        =         ix +8
gk27      init      0
ix        =         ix +8
gk28      init      0
ix        =         ix +8
gk29      init      0
ix        =         ix +8
gk30      init      0
ix        =         ix +8
gk31      init      0
ix        =         ix +8
gk32      init      0
ix        =         ix +8
gk33      init      0
ix        =         ix +8
gk34      init      0
ix        =         ix +8
gk35      init      0
ix        =         ix +8
gk36      init      0
ix        =         ix +8
gk37      init      0
ix        =         ix +8
gk38      init      0
ix        =         ix +8
gk39      init      0
ix        =         ix +8
gk40      init      0
ix        =         ix +8
gk41      init      0
ix        =         ix +8
gk42      init      0
ix        =         ix +8
gk43      init      0
ix        =         ix +8
gk44      init      0
ix        =         ix +8
gk45      init      0
ix        =         ix +8
gk46      init      0
ix        =         ix +8
gk47      init      0
ix        =         ix +8
gk48      init      0
ix        =         ix +8
gk49      init      0
ix        =         ix +8
gk50      init      0
ix        =         ix +8
gk51      init      0
ix        =         ix +8
gk52      init      0
ix        =         ix +8
gk53      init      0
ix        =         ix +8
gk54      init      0
ix        =         ix +8
gk55      init      0
ix        =         ix +8
gk56      init      0
ix        =         ix +8
gk57      init      0
ix        =         ix +8
gk58      init      0
ix        =         ix +8
gk59      init      0
ix        =         ix +8

// GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

// BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkWrapMode init      0

// GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

// TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

// SET_INITIAL_VALUES  VALUE | HANDLE

// INSTRUCTIONS AND INFO PANEL

// TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

// END OF FLTK INTERFACE CODE

giPartialsEnv ftgen     1, 0, 1024, 20, 6, 1, i(gkshape)     // WINDOW USED TO SHAPE
gisine    ftgen     0, 0, 4096, 10, 1

          opcode    AdditiveTone, a, kkkiiii
kfreq, kphase, kWrapMode, icount, inpartials, iwaveform, iPartsEnv xin // READ IN UDO INPUT PARAMETERS
amix      init      0                                        // INITIALISE AUDIO MIX VARIABLE
          if kWrapMode==0 then                               // IF 'WRAP-AROUND' MODE IS SELECTED...
kphase1   wrap      (icount/(inpartials-1)) - kphase, 0, 1   // ...CALCULATE THE PHASE FOR THIS PARTIAL AND WRAP-AROUND OUT OF RANGE VALUES
          else                                               // OTHERWISE ('LIMIT' MODE HAS BEEN SELECTED)
kphase1   =         (icount/(inpartials-1)) - kphase         // ...CALCULATE THE PHASE FOR THIS PARTIAL. OUT OF RANGE VALUES WILL BE LIMITED BY THE table OPCODE
          endif                                              // END OF CONDITIONAL BRANCH
kamp      tablei    kphase1, iPartsEnv, 1                    // READ AMPLITUDE VALUE FOR THIS PARTIAL FROM THE WINDOW TABLE
kamp      port      kamp, 0.05                               // APPLY PORTAMENTO SMOOTHING TO AMPLITUDE CHANGES (CAUSED BY CHANGES TO THE WINDOW FUNCTION)
asig      oscili    kamp, kfreq + (kfreq*icount), iwaveform  // CREATE AN AUDIO SIGNAL FOR THIS PARTIAL
icount    =         icount + 1                               // INCREMENT THE COUNTER (IN READINESS FOR THE NEXT PARTIAL)
          if icount<inpartials then                          // IF WE HAVEN'T YET REACHED THE FULL COMPLEMENT OF PARTIALS...
amix      AdditiveTone kfreq, kphase, kWrapMode, icount, inpartials, iwaveform, iPartsEnv // ...CALL THE UDO AGAIN (WITH THE INCREMENTED COUNTER)
          endif                                              // ENDO IF CONDITIONAL BRANCH
          xout      amix+asig
          endop

          instr     1
inpartials =         59                                      // NUMBER OF PARTIALS THAT WILL FORM THE ADDITIVE SYNTHESIS TONE

// UPDATE WINDOW/FUNCTION TABLE
ktrig1    changed   gkshape                                  // IF WINDOW/ENVELOPE SHAPE HAS BEEN MODIFIED USING ITS FLTK SLIDER GENERATE A TRIGGER INPULSE
          if ktrig1==1 then                                  // ...IF A TRIGGER IMPULSE HAS BEEN GENERATED...
          reinit    UPDATE_GEN_TABLE                         // BEGIN A REINITIALISATION PASS FROM THE GIVEN LABEL
          endif                                              // END OF CONDITIONAL BRANCH
UPDATE_GEN_TABLE:                                            // A LABEL. REINITIALISATION PASS BEGINS FROM HERE
giPartialsEnv ftgen     1, 0, 1024, 20, 6, 1, i(gkshape)     // WINDOW/ENVELOPE IS REWRITTEN
          rireturn                                           // RETURN FORM REINITIALISATION PASS

// UPDATE FLTK SLIDERS
kmetro    metro     5                                        // METRONOME OF TRIGGER IMPULSES (10 PER SECOND)
          if kmetro==1 then                                  // IS A METRONOME PULSE HAS BEEN GENERATED...
ktrig2    changed   gkphase                                  // GENERATE A TRIGGER IMPULSE IF PHASE SLIDER IS MOVED
          endif                                              // END OF CONDITIONAL BRANCH
          if ktrig1+ktrig2==1&&gkFLTKUpdate==1 then          // IF EITHER OF THE PREVIOUS TWO TRIGGERS IS ACTIVE *AND* IF 'Update' BUTTON IS ON...
          reinit    UPDATE2                                  // BEGIN A REINITIALISATION PASS FROM THE GIVEN LABEL
          endif                                              // END OF CONDITIONAL BRANCH
UPDATE2:                                                     // A LABEL. REINITIALISATION PASS BEGINS FROM HERE

          if i(gkWrapMode)==0 then
iphase1   wrap      ((1-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase1   =         ((1-1)/(inpartials-1)) - i(gkphase)
          endif
iamp1     table     iphase1, giPartialsEnv, 1                // EXPAND MACRO MULTIPLE TIMES
          if i(gkWrapMode)==0 then
iphase2   wrap      ((2-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase2   =         ((2-1)/(inpartials-1)) - i(gkphase)
          endif
iamp2     table     iphase2, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase3   wrap      ((3-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase3   =         ((3-1)/(inpartials-1)) - i(gkphase)
          endif
iamp3     table     iphase3, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase4   wrap      ((4-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase4   =         ((4-1)/(inpartials-1)) - i(gkphase)
          endif
iamp4     table     iphase4, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase5   wrap      ((5-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase5   =         ((5-1)/(inpartials-1)) - i(gkphase)
          endif
iamp5     table     iphase5, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase6   wrap      ((6-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase6   =         ((6-1)/(inpartials-1)) - i(gkphase)
          endif
iamp6     table     iphase6, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase7   wrap      ((7-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase7   =         ((7-1)/(inpartials-1)) - i(gkphase)
          endif
iamp7     table     iphase7, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase8   wrap      ((8-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase8   =         ((8-1)/(inpartials-1)) - i(gkphase)
          endif
iamp8     table     iphase8, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase9   wrap      ((9-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase9   =         ((9-1)/(inpartials-1)) - i(gkphase)
          endif
iamp9     table     iphase9, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase10  wrap      ((10-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase10  =         ((10-1)/(inpartials-1)) - i(gkphase)
          endif
iamp10    table     iphase10, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase11  wrap      ((11-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase11  =         ((11-1)/(inpartials-1)) - i(gkphase)
          endif
iamp11    table     iphase11, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase12  wrap      ((12-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase12  =         ((12-1)/(inpartials-1)) - i(gkphase)
          endif
iamp12    table     iphase12, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase13  wrap      ((13-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase13  =         ((13-1)/(inpartials-1)) - i(gkphase)
          endif
iamp13    table     iphase13, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase14  wrap      ((14-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase14  =         ((14-1)/(inpartials-1)) - i(gkphase)
          endif
iamp14    table     iphase14, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase15  wrap      ((15-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase15  =         ((15-1)/(inpartials-1)) - i(gkphase)
          endif
iamp15    table     iphase15, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase16  wrap      ((16-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase16  =         ((16-1)/(inpartials-1)) - i(gkphase)
          endif
iamp16    table     iphase16, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase17  wrap      ((17-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase17  =         ((17-1)/(inpartials-1)) - i(gkphase)
          endif
iamp17    table     iphase17, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase18  wrap      ((18-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase18  =         ((18-1)/(inpartials-1)) - i(gkphase)
          endif
iamp18    table     iphase18, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase19  wrap      ((19-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase19  =         ((19-1)/(inpartials-1)) - i(gkphase)
          endif
iamp19    table     iphase19, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase20  wrap      ((20-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase20  =         ((20-1)/(inpartials-1)) - i(gkphase)
          endif
iamp20    table     iphase20, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase21  wrap      ((21-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase21  =         ((21-1)/(inpartials-1)) - i(gkphase)
          endif
iamp21    table     iphase21, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase22  wrap      ((22-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase22  =         ((22-1)/(inpartials-1)) - i(gkphase)
          endif
iamp22    table     iphase22, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase23  wrap      ((23-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase23  =         ((23-1)/(inpartials-1)) - i(gkphase)
          endif
iamp23    table     iphase23, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase24  wrap      ((24-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase24  =         ((24-1)/(inpartials-1)) - i(gkphase)
          endif
iamp24    table     iphase24, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase25  wrap      ((25-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase25  =         ((25-1)/(inpartials-1)) - i(gkphase)
          endif
iamp25    table     iphase25, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase26  wrap      ((26-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase26  =         ((26-1)/(inpartials-1)) - i(gkphase)
          endif
iamp26    table     iphase26, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase27  wrap      ((27-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase27  =         ((27-1)/(inpartials-1)) - i(gkphase)
          endif
iamp27    table     iphase27, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase28  wrap      ((28-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase28  =         ((28-1)/(inpartials-1)) - i(gkphase)
          endif
iamp28    table     iphase28, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase29  wrap      ((29-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase29  =         ((29-1)/(inpartials-1)) - i(gkphase)
          endif
iamp29    table     iphase29, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase30  wrap      ((30-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase30  =         ((30-1)/(inpartials-1)) - i(gkphase)
          endif
iamp30    table     iphase30, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase31  wrap      ((31-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase31  =         ((31-1)/(inpartials-1)) - i(gkphase)
          endif
iamp31    table     iphase31, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase32  wrap      ((32-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase32  =         ((32-1)/(inpartials-1)) - i(gkphase)
          endif
iamp32    table     iphase32, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase33  wrap      ((33-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase33  =         ((33-1)/(inpartials-1)) - i(gkphase)
          endif
iamp33    table     iphase33, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase34  wrap      ((34-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase34  =         ((34-1)/(inpartials-1)) - i(gkphase)
          endif
iamp34    table     iphase34, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase35  wrap      ((35-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase35  =         ((35-1)/(inpartials-1)) - i(gkphase)
          endif
iamp35    table     iphase35, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase36  wrap      ((36-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase36  =         ((36-1)/(inpartials-1)) - i(gkphase)
          endif
iamp36    table     iphase36, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase37  wrap      ((37-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase37  =         ((37-1)/(inpartials-1)) - i(gkphase)
          endif
iamp37    table     iphase37, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase38  wrap      ((38-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase38  =         ((38-1)/(inpartials-1)) - i(gkphase)
          endif
iamp38    table     iphase38, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase39  wrap      ((39-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase39  =         ((39-1)/(inpartials-1)) - i(gkphase)
          endif
iamp39    table     iphase39, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase40  wrap      ((40-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase40  =         ((40-1)/(inpartials-1)) - i(gkphase)
          endif
iamp40    table     iphase40, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase41  wrap      ((41-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase41  =         ((41-1)/(inpartials-1)) - i(gkphase)
          endif
iamp41    table     iphase41, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase42  wrap      ((42-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase42  =         ((42-1)/(inpartials-1)) - i(gkphase)
          endif
iamp42    table     iphase42, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase43  wrap      ((43-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase43  =         ((43-1)/(inpartials-1)) - i(gkphase)
          endif
iamp43    table     iphase43, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase44  wrap      ((44-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase44  =         ((44-1)/(inpartials-1)) - i(gkphase)
          endif
iamp44    table     iphase44, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase45  wrap      ((45-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase45  =         ((45-1)/(inpartials-1)) - i(gkphase)
          endif
iamp45    table     iphase45, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase46  wrap      ((46-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase46  =         ((46-1)/(inpartials-1)) - i(gkphase)
          endif
iamp46    table     iphase46, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase47  wrap      ((47-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase47  =         ((47-1)/(inpartials-1)) - i(gkphase)
          endif
iamp47    table     iphase47, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase48  wrap      ((48-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase48  =         ((48-1)/(inpartials-1)) - i(gkphase)
          endif
iamp48    table     iphase48, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase49  wrap      ((49-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase49  =         ((49-1)/(inpartials-1)) - i(gkphase)
          endif
iamp49    table     iphase49, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase50  wrap      ((50-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase50  =         ((50-1)/(inpartials-1)) - i(gkphase)
          endif
iamp50    table     iphase50, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase51  wrap      ((51-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase51  =         ((51-1)/(inpartials-1)) - i(gkphase)
          endif
iamp51    table     iphase51, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase52  wrap      ((52-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase52  =         ((52-1)/(inpartials-1)) - i(gkphase)
          endif
iamp52    table     iphase52, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase53  wrap      ((53-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase53  =         ((53-1)/(inpartials-1)) - i(gkphase)
          endif
iamp53    table     iphase53, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase54  wrap      ((54-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase54  =         ((54-1)/(inpartials-1)) - i(gkphase)
          endif
iamp54    table     iphase54, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase55  wrap      ((55-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase55  =         ((55-1)/(inpartials-1)) - i(gkphase)
          endif
iamp55    table     iphase55, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase56  wrap      ((56-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase56  =         ((56-1)/(inpartials-1)) - i(gkphase)
          endif
iamp56    table     iphase56, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase57  wrap      ((57-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase57  =         ((57-1)/(inpartials-1)) - i(gkphase)
          endif
iamp57    table     iphase57, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase58  wrap      ((58-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase58  =         ((58-1)/(inpartials-1)) - i(gkphase)
          endif
iamp58    table     iphase58, giPartialsEnv, 1
          if i(gkWrapMode)==0 then
iphase59  wrap      ((59-1)/(inpartials-1)) - i(gkphase), 0, 1
          else
iphase59  =         ((59-1)/(inpartials-1)) - i(gkphase)
          endif
iamp59    table     iphase59, giPartialsEnv, 1
          rireturn                                           // RETURN FROM REINITIALISATION PASS

asig      AdditiveTone gkfrq, gkphase, gkWrapMode, 0, inpartials, gisine, giPartialsEnv // CALL UDO FOR GENERATING ADDITIVE SYNTHESIS TONE (UDO WILL BE RECALLED RECURSIVELY WITHIN ITSELF)
          outall    (asig*gkamp)*.39                         // SEND AUDIO BACK TO OUTPUT. SCALE WITH FLTK AMPLITUDE CONTROL
          endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING.)
e
</CsScore>
</CsoundSynthesizer>
