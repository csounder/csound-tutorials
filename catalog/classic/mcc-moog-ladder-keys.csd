<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-moog-ladder-keys.csd: moogladder on the Keyboard
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; CREATE A FLTK VIRTUAL KEYBOARD WITHIN THIS WINDOW

; TEXT BOXES - blank out top part of virtual keyboard
; TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; KNOBS      MIN | MAX | EXP | TYPE |   DISP    | WIDTH | X | Y
gkcf      init      500                        ; Cutoff, 20 to 20000
gkres     init      0.5                        ; Resonance, 0 to 1
gkvol     init      0.5                        ; Volume, 0 to 1

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkKybdTrack init      1                        ;

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkwaveform init      0

; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
kporttime linseg    0, 0.001, 0.005, 1, 0.005  ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
icps      =         cpsmidinn(p4)              ; read oscillator frequency from midi input
kcf       portk     gkcf, kporttime            ; SMOOTH MOVEMENT OF SLIDER VARIABLE
          if gkwaveform==0 then
asig      vco2      0.5, icps, 0               ; GENERATE A SAWTOOTH WAVEFORM
          elseif gkwaveform==1 then
asig      vco2      0.5, icps, 2, 0.5          ; GENERATE A SQUARE WAVEFORM
          else
asig      pinkish   0.5
          endif
          if gkKybdTrack==1 then               ; if keyboard tracking switch is on...
kratio    =         kcf/20                     ; derive cutoff frequency as a ratio with minimum frequency
kcf       limit     icps*kratio, 20, sr/2      ; derive cutoff frequency from this ratio and and note played
          endif
ares      moogladder asig, kcf, gkres
aenv      linsegr   -70, 0.01, 0, 0.01, -70
          outall    (ares*ampdb(aenv)*gkvol)*5.9 ; FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND RESCALED USING gkgain SLIDER VARIABLE
          endin
</CsInstruments>
<CsScore>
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
