<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-one-waveguide.csd: One Waveguide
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
kingain   init      0.504                ; InputGain, 0 to 1
kfreq     init      0.482                ; Frequency, 0 to 1
gkfreq    tablei    kfreq, giExp1, 1

kcutoff   init      0.62                 ; Lowpass cutoff frequency, 0 to 1
gkcutoff  tablei    kcutoff, giExp2, 1

gkfeedback init      0.691               ; Feedback, 0 to 0.999
gkamp     init      0.636                ; Output amplitude scaling, 0 to 1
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

          instr     2
iporttime =         0.01                 ; I-RATE VARIABLE DEFINITION OF PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE
kfreq     portk     gkfreq, kporttime    ; SMOOTH VARIABLE CHANGES WITH PORTK
afreq     interp    kfreq                ; INTERPOLATE TO CREATE A-RATE VERSION OF K-RATE VARIABLE

; OUTPUT OPCODE |  INPUT | DELAY/COMB_FREQ | LPF_CUTOFF_FREQ | FEEDBACK_RATIO
aresL     wguide1   gasigL, afreq, gkcutoff, gkfeedback
aresR     wguide1   gasigR, afreq, gkcutoff, gkfeedback

          outs      aresL * gkamp, aresR * gkamp ; SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
          clear     gasigL, gasigR       ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
