<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pwm-synth.csd: Pulse Width, LFO and Ladder
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL   | WIDTH | HEIGHT | X | Y

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkFLTK_MIDI init      0
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS              MIN | MAX | EXP | TYPE | DISP    | WIDTH | HEIGHT | X | Y
gkcps     init      100                  ; Frequency, 2 to 10000
gkleak    init      0                    ; Integrator leak, 0 to 1
gknyx     init      0.5                  ; Number of Harmonics, 0 to 1
gkpw      init      0.5                  ; Pulse width, 0 to 1
gkPWMamt  init      1                    ; PWM modulation amount, 0 to 1
gkPWMspd  init      0.15                 ; PWM modulation speed, 0.001 to 50
gkMVCFcf  init      12                   ; Moog VCF Cutoff Frequency (CC#1), 4 to 14
gkMVCFres init      0.4                  ; Moog VCF resonance, 0 to .9
gkgain    init      0.5                  ; Output gain, 0 to 1

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkwave    init      2                    ; VCO waveform:, 1 to 3
gkPWMwave init      0                    ; PWM modulation source:, 0 to 8

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; kout,ihandle  FLtext "label",   imin, imax, istep, itype, iwidth, iheight, ix, iy
gkAttTim  init      0.01                 ; Attack time, 0 to 1
gkAttLev  init      0.9                  ; Attack level, 0 to 1
gkDecTim  init      0.1                  ; Decay time, 0 to 1
gkSusLev  init      0.1                  ; Sustain level, 0 to 1
gkRelTim  init      0.1                  ; Release time, 0 to 1
gkRelLev  init      0                    ; Release level, 0 to 1

; SET INITIAL VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 131072, 10, 1  ; audio function

          instr     1                    ; MIDI INPUT INSTRUMENT
          if gkFLTK_MIDI=1 then          ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                        ; TURN THIS INSTRUMENT OFF
          endif                          ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)        ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127             ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp     ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL, aoutR         ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                    ; GBUZZ INSTRUMENT
; MIDI INPUT
; OUTPUT                 OPCODE          CHANNEL | CC.NUMBER | MIN | MAX
kMVCFcf   =         0                    ; controller 1, 0 to 1
ktrig     changed   kMVCFcf              ; IF THE VARIABLE 'kptr' CHANGES FROM ITS PREVIOUS VALUE,
; I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
kMVCFcf   scale     kMVCFcf, 14, 4       ; RESCALE VARIABLE
; OPCODE      |   TRIGGER | VALUE | HANDLE

kactive1  active    1                    ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkFLTK_MIDI=0&&kactive1=0 then ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                        ; TURN THIS INSTRUMENT
          endif                          ; END OF CONDITIONAL BRANCHING
          if gkFLTK_MIDI = 1 then        ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kgain     =         gkgain               ; SET kamp TO FLTK SLIDER VALUE gkamp
kcps      =         gkcps                ; SET FUNDEMENTAL TO FLTK SLIDER gkfund
          else                           ; OTHERWISE...
kcps      =         p4                   ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kgain     =         p5 * gkgain          ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
          endif                          ; END OF CONDITIONAL BRANCHING

; PITCH BEND
iSemitoneBendRange =         2           ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                    ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                    ; PITCH BEND VARIABLE (IN oct FORMAT)
koct      =         octcps(kcps)
kcps      =         cpsoct(koct + kbend)

kporttime linseg    0, 0.001, 0.03
kpw       portk     gkpw, kporttime
kcps      portk     kcps, kporttime
kMVCFcf   portk     gkMVCFcf, kporttime

ifn       =         gisine
imaxd     =         1
kSwitch   changed   gkleak, gknyx, gkwave, gkPWMwave
          if kSwitch=1 then              ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE               ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
          if i(gkPWMwave)==6 then
kPWMmod   randomh   -gkPWMamt, gkPWMamt, gkPWMspd
          elseif i(gkPWMwave)==7 then
kPWMmod   randomi   -gkPWMamt, gkPWMamt, gkPWMspd
          elseif i(gkPWMwave)==8 then
kPWMmod   linsegr   0, i(gkAttTim)+0.0001, i(gkAttLev), i(gkDecTim)+0.0001, i(gkSusLev), i(gkRelTim)+0.0001, i(gkRelLev)
kPWMmod   =         kPWMmod*gkPWMamt
          else
kPWMmod   lfo       gkPWMamt, gkPWMspd, i(gkPWMwave)
          endif
kpw       mirror    kpw+((kPWMmod+gkPWMamt)*.5), 0, 1 ; REFLECT OUT OF RANGE VALUES
aenv      linsegr   0, 0.01, 1, 0.01+i(gkRelTim)+0.0001, 0 ; ANTI-CLICK ENVELOPE
asig      vco       gkgain*aenv, kcps, i(gkwave), kpw, ifn, imaxd, i(gkleak), i(gknyx) ; , 0, 0
          rireturn                       ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
iscale    =         1
asig      moogvcf   asig, cpsoct(kMVCFcf), gkMVCFres, iscale
          outs      asig, asig
          endin

          instr     3                    ; UPDATE FLTK LABELS
ktrig     changed   gkPWMwave
          if ktrig==1 then
          reinit    update
          endif
update:
          if i(gkPWMwave)==0 then
SPWMwavename =         "sine"
          elseif i(gkPWMwave)==1 then
SPWMwavename =         "triangle"
          elseif i(gkPWMwave)==2 then
SPWMwavename =         "square (bipolar)"
          elseif i(gkPWMwave)==3 then
SPWMwavename =         "square (unipolar)"
          elseif i(gkPWMwave)==4 then
SPWMwavename =         "sawtooth (up)"
          elseif i(gkPWMwave)==5 then
SPWMwavename =         "sawtooth (down)"
          elseif i(gkPWMwave)==6 then
SPWMwavename =         "random (samp+hold)"
          elseif i(gkPWMwave)==7 then
SPWMwavename =         "random (interp.)"
          elseif i(gkPWMwave)==8 then
SPWMwavename =         "envelope"
          endif

          rireturn

ktrig2    changed   gkwave
          if ktrig2==1 then
          reinit    update2
          endif
update2:
          if i(gkwave)==1 then
Swavename =         "saw"
          elseif i(gkwave)==2 then
Swavename =         "square/PWM"
          else
Swavename =         "Triangle/Saw/Ramp"
          endif

          endin
</CsInstruments>
<CsScore>
i 3 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
