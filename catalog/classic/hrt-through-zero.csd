<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-through-zero.csd: Through-Zero Flanger
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         2
nchnls    =         2
0dbfs     =         1

gitri     ftgen     0, 0, 131072, 7, 0, 65536, 1, 65536, 0 ; POSITIVE DOMAIN TRIANGLE WAVE
giExp1    ftgen     0, 0, 129, -25, 0, 0.0001, 128, 1.0 ; TABLE FOR EXP SLIDER

          opcode    FilePlay2, aa, Skoo            ; Credit to Joachim Heintz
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

          instr     10                             ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkingain  init      0.544                          ; Live_Input_Gain, 0 to 1
kdlt      init      0.106                          ; Delay time, 0 to 1
gkdlt     tablei    kdlt, giExp1, 1

gkmix     init      0.816                          ; Dry wet mix, 0 to 1
gkfeedamt init      0.733                          ; Feedback amount, -0.99 to 0.99
gkamp     init      0.73                           ; Output amplitude rescaling, 0 to 1
gkFlaDepth init      0.00484                       ; Flanger modulation depth, 0 to 0.01
gkFlaRate init      -0.496                         ; Flanger modulation rate hz, -1 to 1
gkinput   init      0                              ; Input, 0 to 1: Audio File | Live Input
gkmode    init      0                              ; Mode

          endif
          endin

          instr     1                              ; PLAYS FILE
          if gkinput==0 then                       ; IF FILE INPUT IS SELECTED...
Sfile     =         "loop.wav"                     ; _Browse1
gasigL, gasigR FilePlay2 Sfile, 1, 0, 1            ; GENERATE 2 AUDIO SIGNALS FROM A SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                     ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1             ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain               ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain               ; SCALE USING 'Input Gain' SLIDER
          endif                                    ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                              ; FLANGER-DELAY INSTRUMENT
iporttime =         .1                             ; PORTAMENTO TIME
kporttime linseg    0, .001, iporttime, 1, iporttime ; USE OF AN ENVELOPE VALUE THAT QUICKLY RAMPS UP FROM ZERON TO THE REQUIRED VALUE PREVENTS VARIABLES GLIDING TO THEIR REQUIRED VALUES EACH TIME THE INSTRUMENT IS STARTED
kdlt      portk     gkdlt, kporttime               ; PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
adlt      interp    kdlt                           ; A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'

amod      oscil     gkFlaDepth, gkFlaRate, gitri   ; OSCILLATOR THAT MAKES USE OF THE POSITIVE DOMAIN ONLY TRIANGLE WAVE IN FUNCTION TABLE 1

adlt      sum       adlt, amod                     ; STATIC DELAY TIME AND MODULATING DELAY TIME ARE SUMMED
; REMEMBER THAT THE LENGTH OF THE DELAY BUFFER DEFINED WILL HAVE TO TAKE ACCOUNT OF THE SUMMED MAXIMUM OF THE STATIC DELAY TIME AND MODULATING DELAY TIME

; ;;LEFT CHANNEL DELAY
abufferL  delayr    1.2                            ; CREATE A DELAY BUFFER OF 1.2 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigL  deltap3   adlt                           ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigL + (adelsigL*gkfeedamt)  ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER

; ;;RIGHT CHANNEL DELAY
abufferR  delayr    1.2                            ; CREATE A DELAY BUFFER OF 1.2 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigR  deltap3   adlt                           ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigR + (adelsigR*gkfeedamt)  ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER

aL        ntrpol    gasigL, -adelsigL, gkmix       ; CREATE DRY/WET MIX
aR        ntrpol    gasigR, -adelsigR, gkmix       ; CREATE DRY/WET MIX

          outs      aL * gkamp, aR * gkamp         ; CREATE A MIX BETWEEN THE WET AND THE DRY SIGNALS AT THE OUTPUT
          clear     gasigL, gasigR                 ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 -1  ; GUI
i 2  0 -1  ; INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 12
</CsScore>
</CsoundSynthesizer>
