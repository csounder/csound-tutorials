<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen31-mix.csd: GEN31: Mix Spectra from Another Table
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1          ; Play tone
gkSclFrq  init      0          ; Rescale frequency

; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS      MIN  |  MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X   | Y
gkfrq     init      50         ; Frequency, 0.1 to 5000
gkamp     init      0.3        ; Global amplitude, 0 to 1
; VALUE INPUT BOXES      MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkpna     init      1          ; Partial nr: A, 0 to 200
gkstra    init      1          ; Strength: A, 0 to 1
gkphsa    init      0          ; Phase: A, 0 to 360
gkpnb     init      2          ; Partial nr: B, 0 to 200
gkstrb    init      0.5        ; Strength: B, 0 to 1
gkphsb    init      0          ; Phase: B, 0 to 360
gkpnc     init      3          ; Partial nr: C, 0 to 200
gkstrc    init      0.6        ; Strength: C, 0 to 1
gkphsc    init      0          ; Phase: C, 0 to 360
gkpnd     init      4          ; Partial nr: D, 0 to 200
gkstrd    init      0.4        ; Strength: D, 0 to 1
gkphsd    init      0          ; Phase: D, 0 to 360
gkpne     init      5          ; Partial nr: E, 0 to 200
gkstre    init      0.18       ; Strength: E, 0 to 1
gkphse    init      0          ; Phase: E, 0 to 360
gkpnf     init      6          ; Partial nr: F, 0 to 200
gkstrf    init      0.15       ; Strength: F, 0 to 1
gkphsf    init      0          ; Phase: F, 0 to 360
gkpng     init      7          ; Partial nr: G, 0 to 200
gkstrg    init      0.14       ; Strength: G, 0 to 1
gkphsg    init      0          ; Phase: G, 0 to 360
gkpnh     init      8          ; Partial nr: H, 0 to 200
gkstrh    init      0.13       ; Strength: H, 0 to 1
gkphsh    init      0          ; Phase: H, 0 to 360
gkpni     init      9          ; Partial nr: I, 0 to 200
gkstri    init      0.12       ; Strength: I, 0 to 1
gkphsi    init      0          ; Phase: I, 0 to 360
gkpnj     init      10         ; Partial nr: J, 0 to 200
gkstrj    init      0.1        ; Strength: J, 0 to 1
gkphsj    init      0          ; Phase: J, 0 to 360

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknh      init      60         ; Number of harmonics, 1 to 80
gklh      init      1          ; Lowest harmonic, 1 to 80
; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X  | Y

; SLIDERS      MIN  |  MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X   | Y
gkr       init      0.5        ; Power, 0 to 2
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1          ; UPDATES FUNCTION TABLE
ktrig     changed   gkpna, gkstra, gkphsa, gkpnb, gkstrb, gkphsb, gkpnc, gkstrc, gkphsc, gkpnd, gkstrd, gkphsd, gkpne, \
                      gkstre, gkphse, gkpnf, gkstrf, gkphsf, gkpng, gkstrg, gkphsg, gkpnh, gkstrh, gkphsh, gkpni, \
                      gkstri, gkphsi, gkpnj, gkstrj, gkphsj, gknh, gklh, gkr
          if ktrig=1 then      ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE     ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO RECREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                        ; A LABEL. BEGIN REINITIALIZATION FROM HERE.
; CREATE THE GEN31 FUNCTION TABLE.
; FUNCTION TABLE NUMBER IS DEFINED EXPLICITLY (I.E. NOT ZERO) SO THAT THE OLD TABLE WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE
isrc      ftgen     2, 0, 4096, 11, i(gknh), i(gklh), i(gkr)
iwave     ftgen     1, 0, 4096, -31, isrc, i(gkpna), i(gkstra), i(gkphsa), i(gkpnb), i(gkstrb), i(gkphsb), i(gkpnc), \
                      i(gkstrc), i(gkphsc), i(gkpnd), i(gkstrd), i(gkphsd), i(gkpne), i(gkstre), i(gkphse), i(gkpnf), \
                      i(gkstrf), i(gkphsf), i(gkpng), i(gkstrg), i(gkphsg), i(gkpnh), i(gkstrh), i(gkphsh), i(gkpni), \
                      i(gkstri), i(gkphsi), i(gkpnj), i(gkstrj), i(gkphsj)
          endif                ; END OF THIS CONDITIONAL BRANCH
          if gkOnOff=1 then    ; IF ON/OFF BUTTON IS ON...
kporttime linseg    0, 0.001, 0.01 ; CREATE A FUNCTION THAT RISES QUICKLY TO A HELD VALUE THAT WILL BE USED FOR PORTAMENTO TIME
kfrq      portk     gkfrq, kporttime ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
kamp      portk     gkamp, kporttime ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
          if gkSclFrq==1 then  ; IF RESCALING FREQUENCY BUTTON IS ACTIVATED...
kfrq      =         kfrq/gkpna ; DIVIDE BASE FREQUENCY BY THE PARTIAL NUMBER OF THE FIRST PARTIAL
          endif                ; END OF THIS CONDITIONAL BRANCH
a1        oscili    kamp, kfrq, iwave ; CREATE AN AUDIO OSCILLATOR THAT WILL USE THE GEN31 DESIGNED WAVEFORM
          outall    a1*.85     ; SEND THE AUDIO TO THE OUTPUT. APPLY THE AMPLITUDE ENVELOPE
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
