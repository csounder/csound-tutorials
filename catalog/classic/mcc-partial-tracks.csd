<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-partial-tracks.csd: Track the Partials
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                   | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; On/Off

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gkmaxtracks init      30                      ; Maximum no tracks, 1 to 100
gkminpts  init      1                         ; Minimum points, 1 to 20
; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS       MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X  | Y
gkthresh  init      0.003                     ; Threshold, 0 to 1
gkscal    init      0.5                       ; Amplitude scaling, 0 to 1
gktrans   init      1                         ; Transposition, 0.125 to 4
gkmaxgap  init      3                         ; Maximum gap, 1 to 10
; SET INITIAL VALUES FOR VALUATORS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; A SINE WAVE (NEEDED FOR THE RESYNTHESIS)
gisine    ftgen     0, 0, 1024, 10, 1
          instr     1
          if gkOnOff=0 then                   ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                             ; TURN THIS INSTRUMENT
          endif                               ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.05            ; A FUNCTION THAT QUICKLY RAMPS UP FROM ZERO THAT WILL BE USED FOR PORTAMENTO TIME
ktrans    portk     gktrans, kporttime        ; PORTAMENTO SMOOTHING APPLIED TO FLTK SLIDER PARAMETER
asigin    diskin2   "AndItsAll.wav", 1, 0, 1  ; CREATE AUDIO SIGNAL OF AUDIO SAMPLE TO WHICH STENCILLING WILL BE APPLIED
ffr, fphs pvsifd    asigin, 1024, 512, 1      ; PVSIFD ANALYSIS
ktrigger  changed   gkmaxtracks               ; IF K-RATE INPUT CHANGES GENERATE AN TRIGGER OUTPUT (MOMENTARY 1)
          if ktrigger=1 then                  ; IF TRIGGER IS '1'...
          reinit    UPDATE                    ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                               ; END OF THE CONDITIONAL BRANCH
UPDATE:                                       ; LABEL 'UPDATE'
ftrks     partials  ffr, fphs, gkthresh, gkminpts, gkmaxgap, i(gkmaxtracks) ; PARTIAL TRACKING
          rireturn
aout      resyn     ftrks, gkscal, ktrans, gkmaxtracks, gisine ; RESYNTHESIS
          outall    aout*3.7                  ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
