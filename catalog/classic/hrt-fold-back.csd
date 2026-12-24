<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-fold-back.csd: Fold
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; TABLE FOR EXP SLIDER
giExp1024 ftgen     0, 0, 129, -25, 0, 1.0, 128, 1024.0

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

          instr     1                    ; GUI
ktrig     metro     10
          if (ktrig == 1) then
kincr     init      0.24                 ; Foldover, 0 to 1
gkincr    tablei    kincr, giExp1024, 1

gkgain    init      0.62                 ; Output_Gain
gkinput   init      1                    ; Input
          endif
          endin

          instr     2
          if gkinput=0 then              ; CHECK STATUS OF gkinput
Sfile1    =         "AndItsAll.wav"      ; _Browse1
asig, asigR FilePlay2 Sfile1, 1, 0, 1    ; READ IN SOUND FILE FROM DISK
          elseif gkinput=1 then          ; CHECK STATUS OF gkinput
Sfile2    =         "808loopMono.wav"    ; _Browse2
asig, asigR FilePlay2 Sfile2, 1, 0, 1    ; READ IN SOUND FILE FROM DISK
          elseif gkinput=2 then          ; CHECK STATUS OF gkinput
asig      diskin2   "fox.wav", 1, 0, 1   ; the live input
          endif                          ; END OF if... BRANCHING
afold     fold      asig, gkincr         ; APPLY SAMPLING RATE FOLDOVER
          outs      afold * gkgain, afold * gkgain ; SEND AUDIO TO OUTPUTS AND RESCALE USING gkgain SLIDER VARIABLE
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
