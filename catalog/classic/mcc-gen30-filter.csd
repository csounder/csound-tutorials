<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen30-filter.csd: GEN30: A Table without the Top
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                        ; Play tone
gkinterp  init      0                                        ; Interpolate
gknorm    init      -1                                       ; Normalise

; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X  | Y

; SLIDERS       MIN  |  MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X   | Y
gkfrq     init      440                                      ; Frequency, 1 to 5000
gkminh    init      1                                        ; Lowest harmonic, 1 to 80
gkmaxh    init      10                                       ; Highest harmonic, 1 to 80
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gksrc     init      1                                        ; Source, 1 to 3
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisaw     ftgen     0, 0, 4096, 7, 1, 4096, -1
gisq      ftgen     0, 0, 4096, 7, 1, 2048, 1, 0, -1, 2048, -1
gitri     ftgen     0, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0
          instr     1
ktrig     changed   gkminh, gkmaxh, gksrc, gkinterp, gknorm  ; If any of the input arguments are changed generate a trigger (momentary '1').
          if ktrig==1 then                                   ; If a trigger has been generated...
          reinit    REBUILD_WAVEFORM                         ; ...reinitialise from label
          endif
REBUILD_WAVEFORM:
ifn       ftgen     1000, 0, 4096, 30*i(gknorm), gisaw+i(gksrc)-1, i(gkminh), i(gkmaxh), sr, i(gkinterp) ; generate a waveform based on chosen source waveform with user-set modifications
          rireturn
          if gkOnOff==1 then                                 ; if 'Play Tone' is activated
asig      oscili    0.1, gkfrq, ifn                          ; audio oscillator using GEN30 waveform
          outs      asig*7.8, asig*7.8
          endif

ktrig     changed   gksrc                                    ; If 'Source' waveform counter is changed generate a trigger
          if ktrig==1 then                                   ; If a trigger has been generated...
          reinit    UPDATE_LABEL                             ; Reinitialise from label.
          endif
UPDATE_LABEL:
          if i(gksrc)==1 then                                ; if 'Source' counter is '1'...
          elseif i(gksrc)==2 then                            ; and so on...
          elseif i(gksrc)==3 then
          endif
          rireturn
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
