<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-compress-knee.csd: A Compressor with a Soft Knee
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TABLES FOR EXP SLIDER
giExp1    ftgen     0, 0, 129, -25, 0, 0.001, 128, 1.0
giExp2    ftgen     0, 0, 129, -25, 0, 0.001, 128, 2.0
giExp100  ftgen     0, 0, 129, -25, 0, 0.125, 128, 100.0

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
gkInGain  init      0.5                 ; Live_Gain, 0 to 1
gkDetGain init      0                   ; Detect: Signal gain, 0 to 1
gkthresh  init      0                   ; Noise gate threshold, 0 to 120
gkloknee  init      48                  ; Low knee break point, 0 to 100
gkhiknee  init      60                  ; High knee break point, 0 to 100
kratio    init      0.552               ; Ratio, 0 to 1
gkratio   tablei    kratio, giExp100, 1

katt      init      0.222               ; Attack time, 0 to 1
gkatt     tablei    katt, giExp1, 1

krel      init      0.666               ; Release time, 0 to 1
gkrel     tablei    krel, giExp1, 1

gklook    init      0.1                 ; Look ahead time, 0 to 1
kgain     init      0.964               ; Make up gain, 0 to 1
gkgain    tablei    kgain, giExp2, 1

gkinput   init      1                   ; Input: Input, 0 to 1: Live Input | Audio File
gkdetect  init      1                   ; Detect: Detect, 0 to 1: Live Input | Audio File
          endif
          endin

          instr     1
Sfile1_new strcpy    ""                 ; INIT TO EMPTY STRING
Sfile1    =         "SynthPad.wav"      ; _Browse1
Sfile1_old strcpyk   Sfile1_new
Sfile1_new strcpyk   Sfile1
kfile1    strcmpk   Sfile1_new, Sfile1_old

          if kfile1 != 0 then           ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE1           ; REINITIALIZE FROM LABEL 'NEW_FILE1'
          endif

Sfile2_new strcpy    ""                 ; INIT TO EMPTY STRING
Sfile2    =         "808loop.wav"       ; _Browse2
Sfile2_old strcpyk   Sfile2_new
Sfile2_new strcpyk   Sfile2
kfile2    strcmpk   Sfile2_new, Sfile2_old

          if kfile2 != 0 then           ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE2           ; REINITIALIZE FROM LABEL 'NEW_FILE2'
          endif

          if gkinput=0 then
aasigL    diskin2   "fox.wav", 1, 0, 1  ; the live input
aasigR    =         aasigL
aasigL    =         aasigL*gkInGain
aasigR    =         aasigR*gkInGain
          else
NEW_FILE1:
aasigL, aasigR FilePlay2 Sfile1, 1, 0, 1
          rireturn
          endif

          if gkdetect=0 then
acsigL    diskin2   "fox.wav", 1, 0, 1  ; the live input
acsigR    =         acsigL
acsigL    =         acsigL*gkInGain
acsigR    =         acsigR*gkInGain
          else
NEW_FILE2:
acsigL, acsigR FilePlay2 Sfile2, 1, 0, 1
          rireturn
          endif

ktrig     changed   gklook
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:
; ar   compress  aasig, acsig,  kthresh,  kloknee,  khiknee,  kratio,  katt,  krel, ilook
aCompL    compress  aasigL, acsigL, gkthresh, gkloknee, gkhiknee, gkratio, gkatt, gkrel, i(gklook)
aCompR    compress  aasigR, acsigR, gkthresh, gkloknee, gkhiknee, gkratio, gkatt, gkrel, i(gklook)
          rireturn
          outs      (aCompL*gkgain)+(acsigL*gkDetGain), (aCompR*gkgain)+(acsigR*gkDetGain)
          endin

          instr     2                   ; PRESETS

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 36  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
