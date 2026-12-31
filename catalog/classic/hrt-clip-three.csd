<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-clip-three.csd: Three Ways to Clip
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 0.001, 128, 1.0  ; TABLE FOR EXP SLIDER
giExp1000 ftgen     0, 0, 129, -25, 0, 1.0, 128, 1000.0 ; TABLE FOR EXP SLIDER

          opcode    FilePlay2, aa, Skoo                 ; Credit to Joachim Heintz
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

          instr     1                                   ; GUI
ktrig     metro     10
          if (ktrig == 1) then
klimit    init      0.322                               ; Limit, 0 to 1
gklimit   tablei    klimit, giExp1, 1

gkarg     init      0.164                               ; Clipping_Point
kpostgain init      0.368                               ; Post gain, 0 to 1
gkpostgain tablei    kpostgain, giExp1000, 1

gkmeth    init      0                                   ; Method
          endif
          endin

          instr     2
Sfile     =         "808loopMono.wav"                   ; _Browse1
asig, asigR FilePlay2 Sfile, 1, 0, 1
kSwitch   changed   gklimit, gkmeth, gkarg              ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                             ; IF A VARIABLE CHANGE INDICATOR IS RECEIVED...
          reinit    START                               ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                         ; END OF CONDITIONAL BRANCHING
START:                                                  ; LABEL
ares      clip      asig, i(gkmeth), i(gklimit), i(gkarg)
          rireturn                                      ; RETURN TO PERFORMANCE PASSES FROM INITIALISATION PASS
          outs ((ares * gkpostgain)*12)*0.2, ((ares * gkpostgain)*12)*0.2
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
