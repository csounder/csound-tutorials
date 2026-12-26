<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-dam-zones.csd: Two Ratios, One Threshold
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; TABLES FOR EXP SLIDER
giExp1    ftgen     0, 0, 129, -25, 0, 0.001, 128, 1.0
giExp100  ftgen     0, 0, 129, -25, 0, 0.01, 128, 100.0
giExp32768 ftgen     0, 0, 129, -25, 0, 1.0, 128, 32768.0

          opcode    FilePlay2, aa, Skoo ; Credit to Joachim Heintz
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

          instr     10                  ; GUI
ktrig     metro     10
          if (ktrig == 1) then
kthreshold init      0.51               ; Threshold, 0 to 1
gkthreshold tablei    kthreshold, giExp32768, 1

kcomp1    init      0.5                 ; Compression up, 0 to 1
gkcomp1   tablei    kcomp1, giExp100, 1

kcomp2    init      0.5                 ; Compression low, 0 to 1
gkcomp2   tablei    kcomp2, giExp100, 1

krtime    init      0                   ; Rise, 0 to 1
gkrtime   tablei    krtime, giExp1, 1

kftime    init      0.334               ; Fall, 0 to 1
gkftime   tablei    kftime, giExp1, 1

kgain     init      0.498               ; Gain, 0 to 1
gkgain    tablei    kgain, giExp100, 1

gkInGain  init      0.307               ; Live_Gain
gkinput   init      1                   ; Input
          endif
          endin

          instr     1
Sfile_new strcpy    ""                  ; INIT TO EMPTY STRING
Sfile     =         "808loop.wav"       ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

          if kfile != 0 then            ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE            ; REINITIALIZE FROM LABEL 'NEW_FILE'
          endif

          if gkinput=0 then
aSigL     diskin2   "fox.wav", 1, 0, 1  ; the live input
aSigR     =         aSigL
aSigL     =         aSigL*gkInGain
aSigR     =         aSigR*gkInGain
          else
NEW_FILE:
aSigL, aSigR FilePlay2 Sfile, 1, 0, 1
          rireturn
          endif

ktrig     changed   gkcomp1, gkcomp2, gkrtime, gkftime
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:
aCompL    dam       aSigL, gkthreshold, i(gkcomp1), i(gkcomp2), i(gkrtime), i(gkftime)
aCompR    dam       aSigR, gkthreshold, i(gkcomp1), i(gkcomp2), i(gkrtime), i(gkftime)
          rireturn
          outs      (aCompL*gkgain)*.87, (aCompR*gkgain)*.87
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 36  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
