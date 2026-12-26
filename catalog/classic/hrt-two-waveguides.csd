<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-two-waveguides.csd: Two Waveguides
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TABLES FOR EXP SLIDER
giExp1    ftgen     0, 0, 129, -25, 0, 20.0, 128, 10000.0
giExp2    ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0

          opcode    FilePlay2, aa, Skoo  ; Credit to Joachim Heintz
; gives stereo output regardless your soundfile is mono or stereo
Sfil, kspeed, iskip, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aL        diskin2   Sfil, kspeed, iskip, iloop
aR        =         aL
          else
aL, aR    diskin2   Sfil, kspeed, iskip, iloop
          endif
          xout      aL, aR
          endop

          instr     1                    ; GUI & INPUT
; GUI
ktrig     metro     10
          if (ktrig == 1) then
kingain   init      0.502                ; InputGain, 0 to 1
kfreq1    init      0.18                 ; Frequency 1, 0 to 1
gkfreq1   tablei    kfreq1, giExp1, 1

kfreq2    init      0.216                ; Frequency 2, 0 to 1
gkfreq2   tablei    kfreq2, giExp1, 1

kcutoff1  init      0.606                ; Lowpass cutoff frequency 1, 0 to 1
gkcutoff1 tablei    kcutoff1, giExp2, 1

kcutoff2  init      0.316                ; Lowpass cutoff frequency 2, 0 to 1
gkcutoff2 tablei    kcutoff2, giExp2, 1

gkfeedback1 init      0.176              ; Feedback 1, 0 to 0.999
gkfeedback2 init      0.292              ; Feedback 2, 0 to 0.999
gkamp     init      0.7                  ; Output amplitude scaling, 0 to 1
kinput    init      0                    ; Input, 0 to 2: Audio File | Live Input | Impulses

Sfile_new strcpy    ""                   ; INIT TO EMPTY STRING
Sfile     =         "Seashore.wav"       ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old
          endif
; INPUT
          if kinput==0 then              ; IF INPUT 'Audio File' IS SELECTED...
kNew_file changed   kfile                ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file=1 then            ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE             ; BEGIN A REINITIALISATION PASS FROM LABEL 'NEW_FILE'
          endif
NEW_FILE:
gasigL, gasigR FilePlay2 Sfile, 1, 0, 1  ; GENERATE 2 AUDIO SIGNALS FROM A SOUND FILE
          rireturn
          elseif kinput==1 then          ; IF INPUT 'Live' IS SELECTED...
asigL     diskin2   "fox.wav", 1, 0, 1   ; the live input
asigR     =         asigL
gasigL    =         asigL * kingain      ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * kingain      ; SCALE USING 'Input Gain' SLIDER
          else                           ; OTHERWISE...
kint      random    0.1, 0.4             ; INTERVAL BETWEEN IMPULSES IS RANDOMISED SLIGHTLY
a1        mpulse    4, kint              ; GENERATE IMPULSES
kcfoct    randomi   6, 12, 2             ; GENERATE RANDOM VALUES FOR FILTER CUTOFF FREQUENCY (OCT FORMAT)
gasigL    butlp     a1, cpsoct(kcfoct)   ; LOWPASS FILTER STREAM OF CLICKS
gasigR    =         gasigL               ; SET RIGHT CHANNEL SIGNAL TO THE SAME AS THE LEFT CHANNEL SIGNAL
          endif
          endin

          instr     2                    ; WGUIDE2 INSTRUMENT
iporttime =         0.1                  ; I-RATE VARIABLE DEFINITION OF PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE
kfreq1    portk     gkfreq1, kporttime   ; SMOOTH VARIABLE CHANGES WITH PORTK
afreq1    interp    kfreq1               ; INTERPOLATE TO CREATE A-RATE VERSION OF K-RATE VARIABLE
kfreq2    portk     gkfreq2, kporttime   ; SMOOTH VARIABLE CHANGES WITH PORTK
afreq2    interp    kfreq2               ; INTERPOLATE TO CREATE A-RATE VERSION OF K-RATE VARIABLE

; OUTPUT OPCODE | INPUT  |    FREQ1&2    | LPF_CUTOFF_FREQ 1&2 | FEEDBACK_RATIO 1&2
aresL     wguide2   gasigL, afreq1, afreq2, gkcutoff1, gkcutoff2, gkfeedback1, gkfeedback2
aresR     wguide2   gasigR, afreq1, afreq2, gkcutoff1, gkcutoff2, gkfeedback1, gkfeedback2
aresL     dcblock2  aresL                ; BLOCK DC OFFSET
aresR     dcblock2  aresR                ; BLOCK DC OFFSET
          outs      aresL * gkamp, aresR * gkamp ; SEND wguide2 OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
          clear     gasigL, gasigR       ; CLEAR GLOBAL AUDIO VARIABLES
          endin

          instr     3                    ; INIT

          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; GUI
i 3 0 0.01  ; INIT
i 2 0 12
</CsScore>
</CsoundSynthesizer>
