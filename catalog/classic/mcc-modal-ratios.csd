<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-modal-ratios.csd: Tibetan Bowl and Other Modal Ratios
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL                                    | WIDTH | HEIGHT | X | Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gksound   init      5                                           ; Sound, 1 to 21
; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SWITCHES                                   ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkSusOnOff init      1                                          ; Sustain On/Off
gkChoOnOff init      1                                          ; Chorus On/Off

; VALUE DISPLAY BOXES     WIDTH | HEIGHT |  X  |  Y

; SLIDERS                   MIN  | MAX | EXP | TYPE | DISP      | WIDTH | HEIGHT | X | Y
gkatt     init      0.002                                       ; Attack Time, 0.001 to 50
gkdec     init      12                                          ; Decay Time, 0.1 to 20
gkdamping init      5.4                                         ; Damping, 0.1 to 100
gkbrite   init      -10                                         ; Brightness, -20 to 20
gkvelocity init      0.1                                        ; Velocity to Brightness, 0 to 1
gkampvar  init      0.5                                         ; Timbral Variation, 0 to 1
gkspeed   init      0.5                                         ; Speed, 0.1 to 2
gkwidth   init      1                                           ; Width, 1 to 0
gkchomix  init      1                                           ; Mix, 0 to 1
gkGlobGain init      0.3                                        ; Global Amplitude, 0 to 1

; SET INITIAL VALUES

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 129, 10, 1

; FUNCTION TABLES STORING MODAL FREQUENCY RATIOS
; plucked string
girtos1   ftgen     0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20

; dahina
girtos2   ftgen     0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02

; banyan
girtos3   ftgen     0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63

; xylophone
girtos4   ftgen     0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147

; tibetan bowl (180mm)
girtos5   ftgen     0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99

; spinel sphere with diameter of 3.6675mm
girtos6   ftgen     0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, \
                      1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, \
                      2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, \
                      2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, \
                      2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043

; pot lid
girtos7   ftgen     0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15

; red cedar wood plate
girtos8   ftgen     0, 0, -4, -2, 1, 1.47, 2.09, 2.56

; tubular bell
girtos9   ftgen     0, 0, -10, -2, 272/437, 538/437, 874/437, 1281/437, 1755/437, 2264/437, 2813/437, 3389/437, 4822/437, 5255/437

; redwood wood plate
girtos10  ftgen     0, 0, -4, -2, 1, 1.47, 2.11, 2.57

; douglas fir wood plate
girtos11  ftgen     0, 0, -4, -2, 1, 1.42, 2.11, 2.47

; uniform wooden bar
girtos12  ftgen     0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12

; uniform aluminum bar
girtos13  ftgen     0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680

; vibraphone 1
girtos14  ftgen     0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642

; vibraphone 2
girtos15  ftgen     0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440

; Chalandi plates
girtos16  ftgen     0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935

; tibetan bowl (152 mm)
girtos17  ftgen     0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027

; tibetan bowl (140 mm)
girtos18  ftgen     0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409

; wine glass
girtos19  ftgen     0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38

; small handbell
girtos20  ftgen     0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, \
                      2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, \
                      4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, \
                      5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, \
                      7.3188262195122, 7.5551829268293

; albert clock bell, belfast
girtos21  ftgen     0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, \
                      1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, \
                      0.809697, 2.391301, 0.254098, 1.901476, 2.366563

giDampCurve ftgen     1, 0, -20000, -16, 1, 20000, -10, 0.001   ; DAMPING CURVE SCALES DURATIONS OF THE DECAY OF EACH PARTIAL
giAmpCurve ftgen     2, 0, 128, -16, 1, 128, -10, 0             ; AMPLITUDE SCALING FOR PARTIALS - A BRIGHTNESS CONTROL
giVelCurve ftgen     0, 0, 128, -16, 0, 128, 20, 1              ; VELOCITY RESPONSE CURVE
giAttTime ftgen     0, 0, 128, -16, 1, 128, 0, 0.001            ; ATTACT TIME CURVE FOR PARTIALS
gilfoshape ftgen     0, 0, 131072, 19, 0.5, 1, 180, 1           ; U-SHAPE PARABOLA

          opcode    ModalAddSyn, a, iiiiiiiii
icps, ivel, iVelSens, iatt, iampvar, isus, ifn, icount, iNRatios xin
iratio    table     icount-1, ifn                               ; RATIO FOR THIS PARTIAL
idur      table     icps*iratio, giDampCurve                    ; DAMPING VALUE FOR THIS PARTIAL - USED TO SCALE THE AMPLITUDE DECAY TIME

iampNdx   table     ivel, giVelCurve, 1                         ; AMPLITUDE SCALING FOR THIS PARTIAL - A BRIGHTNESS CONTROL
iamp      table     (icount-1)/(iNRatios-1), giAmpCurve, 1
iamp      ntrpol    iamp, 1, ivel*iVelSens

iattScl   table     (icount-1)/(iNRatios-1), giAttTime, 1       ; ATTACK TIME SCALING FOR *THIS* PARTIAL

          if isus==1 then
adec      linsegr   0, iattScl*iatt, 0, (p3*idur)-(iattScl*iatt), -98, (p3*idur)-(iattScl*iatt), -98 ; AMPLITUDE DECAY ENVELOPE
          else
adec      linsegr   0, iattScl*iatt, 0, (p3*idur)-(iattScl*iatt), -98, idur*0.4, -98 ; AMPLITUDE DECAY ENVELOPE
          endif

aatt      linseg    0, iattScl*iatt, 1                          ; AMPLITUDE ATTACK ENVELOPE

iampvar   random    1-iampvar, 1
iampvar   pow       iampvar, 2
a1        oscili    ampdb(adec)*iamp*ivel*aatt*iampvar, icps*iratio, gisine ; CREATE THE AUDIO FOR THIS PARTIAL
          if icount<iNRatios then                               ; IF THERE ARE STILL MORE PARTIALS TO BE CREATED...
icount    =         icount+1                                    ; INCREMENT COUNTER
amix      ModalAddSyn icps, ivel, iVelSens, iatt, iampvar, isus, ifn, icount, iNRatios ; CALL THE UDO AGAIN
          endif
          xout      a1/iNRatios + amix                          ; SEND ALL AUDIO BACK TO THE CALLER INSTRUMENT
          endop

          instr     2
ktrig1    changed   gkdamping                                   ; IF 'DAMPING' CURVE PARAMETER IS CHANGED GENERATE A TRIGGER IMPULSE
          if ktrig1==1 then                                     ; IF 'DAMPING' CURVE PARAMETER HAS BEEN CHANGED...
          reinit    update1                                     ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'update1'
          endif                                                 ; END OF CONDITIONAL BRANCH
update1:                                                        ; LABEL - REINITIALISATION BEGINS FROM HERE
giDampCurve ftgen     1, 0, -20000, -16, 1, 20000, -i(gkdamping), 0.001 ; DAMPING CURVE FUNCTION TABLE CREATED WITH NEW CURVATURE VALUE
          rireturn                                              ; RETURN FROM REINITIALISATION PASS

ktrig2    changed   gkbrite                                     ; IF 'BRIGHTNESS' CURVE PARAMETER IS CHANGED GENERATE A TRIGGER IMPULSE
          if ktrig2==1 then                                     ; IF 'BRIGHTNESS' CURVE PARAMETER HAS BEEN CHANGED...
          reinit    update2                                     ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'update2'
          endif                                                 ; END OF CONDITIONAL BRANCH
update2:                                                        ; LABEL - REINITIALISATION BEGINS FROM HERE
giAmpCurve ftgen     2, 0, 128, -16, 1, 128, i(gkbrite), 0      ; DAMPING CURVE FUNCTION TABLE CREATED WITH NEW CURVATURE VALUE
          rireturn                                              ; RETURN FROM REINITIALISATION PASS

ktrig3    changed   gksound                                     ; IF 'SOUND' TYPE SELECTER IS CHANGED GENERATE A TRIGGER IMPULSE
          if ktrig3==1 then                                     ; IF 'SOUND' TYPE SELECTER HAS BEEN CHANGED...
          reinit    update3                                     ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'update3'
          endif                                                 ; END OF CONDITIONAL BRANCH
update3:                                                        ; LABEL - REINITIALISATION BEGINS FROM HERE
iN        =         ftlen(i(gksound)-1+girtos1)                 ; DERIVE NUMBER OF FREQUENCY RATIOS USED IN THE SELECTED ALGORITHM

          if i(gksound)==1 then                                 ; IF SOUND TYPE 1...
Sname     sprintf   "Plucked String (%d)", iN                   ; CREATE A STRING FOR THE NAME OF THIS ALGORITHM. APPEND THE NUMBER OF RATIOS USED IN BRACKETS.

          elseif i(gksound)==2 then                             ; ...AND SO ON...
Sname     sprintf   "Dahina (%d)", iN

          elseif i(gksound)==3 then
Sname     sprintf   "Banyan (%d)", iN

          elseif i(gksound)==4 then
Sname     sprintf   "Xylophone (%d)", iN

          elseif i(gksound)==5 then
Sname     sprintf   "Tibetan Bowl (180mm) (%d)", iN

          elseif i(gksound)==6 then
Sname     sprintf   "Spinel Sphere (%d)", iN

          elseif i(gksound)==7 then
Sname     sprintf   "Pot Lid (%d)", iN

          elseif i(gksound)==8 then
Sname     sprintf   "Red Cedar Wood Plate (%d)", iN

          elseif i(gksound)==9 then
Sname     sprintf   "Tubular Bell (%d)", iN

          elseif i(gksound)==10 then
Sname     sprintf   "Redwood Wood Plate (%d)", iN

          elseif i(gksound)==11 then
Sname     sprintf   "Douglas Fir Wood Plate (%d)", iN

          elseif i(gksound)==12 then
Sname     sprintf   "Uniform Wooden Bar (%d)", iN

          elseif i(gksound)==13 then
Sname     sprintf   "Uniform Aluminium Bar (%d)", iN

          elseif i(gksound)==14 then
Sname     sprintf   "Vibraphone 1 (%d)", iN

          elseif i(gksound)==15 then
Sname     sprintf   "Vibraphone 2 (%d)", iN

          elseif i(gksound)==16 then
Sname     sprintf   "Chalandi Plates (%d)", iN

          elseif i(gksound)==17 then
Sname     sprintf   "Tibetan Bowl (152mm) (%d)", iN

          elseif i(gksound)==18 then
Sname     sprintf   "Tibetan Bowl (140mm) (%d)", iN

          elseif i(gksound)==19 then
Sname     sprintf   "Wine Glass (%d)", iN

          elseif i(gksound)==20 then
Sname     sprintf   "Small Hand Bell (%d)", iN

          elseif i(gksound)==21 then
Sname     sprintf   "Albert Clock Bell (%d)", iN

          endif

          rireturn                                              ; RETURN FROM REINITIALISATION PASS

          endin

          instr     1                                           ; MIDI TRIGGERED INSTRUMENT - CALLS UDO MULTIPLE TIMES
ifn       =         girtos1 + i(gksound) - 1                    ; DERIVE FUNCTION TABLE NUMBER
ivel      =         0+p5*(1-(0))/127                            ; READ IN MIDI VELOCITY
iNRatios  =         ftlen(ifn)                                  ; DERIVE THE NUMBER OF MODAL FREQUENCY RATIOS FROM THE SELECTED FUNCTION TABLE

p3        =         i(gkatt)+i(gkdec)                           ; DERIVE DURATION FROM ATTACK TIME AND DECAY TIME

icps      =         cpsmidinn(p4)                               ; READ IN MIDI PITCH

icount    =         1                                           ; INITIAL VALUE OF COUNTER

aout      ModalAddSyn icps, ivel, i(gkvelocity), i(gkatt), i(gkampvar), i(gkSusOnOff), ifn, icount, iNRatios ; CALL UDO - WILL BE CALLED WITHIN THE UDO ITSELF RECURSIVELY

; STEREO CHORUS
          if gkChoOnOff==1 then
adly1     oscili    1, gkspeed, gilfoshape                      ; CHORUS DELAY TIME LFO 1
adly2     oscili    1, gkspeed, gilfoshape, 0.5                 ; CHORUS DELAY TIME LFO 2
acho1     vdelay    aout*gkGlobGain, adly1+0.1, 2               ; CHORUS SIGNAL 1 (MODULATING DELAY TIME AND THEREFORE MODULATING PITCH ALSO)
acho2     vdelay    aout*gkGlobGain, adly2+0.1, 2               ; CHORUS SIGNAL 2
aL        sum       aout, acho1*gkchomix, acho2*gkchomix*gkwidth ; CREATE LEFT CHANNEL MIX
aR        sum       aout, acho1*gkchomix*gkwidth, acho2*gkchomix ; CREATE RIGHT CHANNEL MIX
; SEND STEREO AUDIO TO OUTPUTS
          outs      (acho1*gkchomix + acho2*gkchomix*gkwidth)*5.9, (acho1*gkchomix*gkwidth + acho2*gkchomix)*5.9
          endif

          outs      (aout*gkGlobGain)*5.9, (aout*gkGlobGain)*5.9
          endin
</CsInstruments>
<CsScore>
i 2 0 14  ; ALWAYS ON INSTRUMENT UPDATES FUNCTION TABLES WHEN REQUIRED
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
