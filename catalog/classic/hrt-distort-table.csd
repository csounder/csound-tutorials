<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-distort-table.csd: Distort with Any Table
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; WAVESHAPING FUNCTIONS
gifn1     ftgen     1, 0, 128, 7, -1, 128, 1               ; SAWTOOTH UP
gifn2     ftgen     2, 0, 128, 10, 1                       ; SINE WAVE
gifn3     ftgen     3, 0, 128, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1 ; ODD PARTIALS
gifn4     ftgen     4, 0, 128, 21, 1                       ; WHITE NOISE
gifn5     ftgen     5, 0, 128, 9, .5, 1, 0                 ; HALF SINE
gifn6     ftgen     6, 0, 128, 7, 1, 64, 1, 0, -1, 64, -1  ; SQUARE WAVE

; TABLE FOR EXP SLIDER
giExp50   ftgen     0, 0, 129, -25, 0, 0.0001, 128, 50.0
giExp20000 ftgen     0, 0, 129, -25, 0, 0.0001, 128, 20000.0

          opcode    FilePlay2, aa, Skoo                    ; Credit to Joachim Heintz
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

          instr     1                                      ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkdist    init      0.778                                  ; Distortion_Amount, 0 to 1
khp       init      0.586                                  ; Half_Point, 0 to 1
gkhp      tablei    khp, giExp20000, 1

koutgain  init      0.754                                  ; Output_Gain, 0 to 1
gkoutgain tablei    koutgain, giExp50, 1

gkfn      init      1                                      ; Function, 0 to 5: Sawtooth Up | Sine Tone | Odd Partials | Noise | Half Sine | Square Wave
          endif
          endin

          instr     2                                      ; DISTORT INSTRUMENT
Sfile     =         "808loopMono.wav"                      ; _Browse1
asig, asigR FilePlay2 Sfile, 1, 0, 1
kSwitch   changed   gkhp, gkfn                             ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                ; IF A VARIABLE CHANGE INDICATOR IS RECEIVED...
          reinit    START                                  ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                            ; END OF CONDITIONAL BRANCHING
START:                                                     ; LABEL
ar        distort   asig, gkdist, i(gkfn)+1, i(gkhp)       ; , istor]
          rireturn                                         ; RETURN TO PERFORMANCE PASSES FROM INITIALISATION PASS
          outs      (ar * gkoutgain)*.77, (ar * gkoutgain)*.77 ; SEND AUDIO TO OUTPUTS AND MULTIPLY BY OUTPUT GAIN FLTK SLIDER
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
