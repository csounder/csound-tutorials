<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-freeze.csd: Freeze the Spectrum
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giFFTattributes0 ftgen     1, 0, 4, -2, 512, 256, 1024, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 2048, 128, 2048, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 4096, 128, 4096, 1

          opcode    FilePlay2, aa, Skoo                      ; Credit to Joachim Heintz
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

          instr     10                                       ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkOutGain init      0.344                                    ; Output_Gain, 0 to 1
gkinput   init      2                                        ; Input, 0 to 2: Live Input | Voice | Drum Loop
gkFFTattributes init      2                                  ; FFTattributes, 0 to 3: 512 256 1024 1 | 1024 256 1024 1 | 2048 128 2048 1 | 4096 128 4096 1
kfreeze   init      0                                        ; Freeze, 0 to 3: No Freeze | Freeze Amplitudes | Freeze Frequencies | Freeze Amplitudes and Frequencies
          if (kfreeze == 0) then
gkfreeza  =         0
gkfreezf  =         0
          elseif (kfreeze == 1) then
gkfreeza  =         1
gkfreezf  =         0
          elseif (kfreeze == 2) then
gkfreeza  =         0
gkfreezf  =         1
          else
gkfreeza  =         1
gkfreezf  =         1
          endif
          endif
          endin

          instr     1
          if gkinput=0 then                                  ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1                       ; the live input
          elseif gkinput=1 && (gkfreeza + gkfreezf)!=2 then  ; IF 'INPUT' SWITCH IS SET TO 'Voice' AND FREEZE ALL IS NOT ACTIVATED THEN IMPLEMENT THE NEXT LINE OF CODE
Sfile1    =         "AndItsAll.wav"                          ; _Browse1
; OUTPUT  OPCODE  FILE_PATH| SPEED | INSKIP | WRAPAROUND (1=ON)
asig, asigR FilePlay2 Sfile1, 1, 0, 1                        ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          elseif gkinput=2 then                              ; IF 'INPUT' SWITCH IS SET TO 'Drum Loop' THEN IMPLEMENT THE NEXT LINE OF CODE
Sfile2    =         "loop.wav"                               ; _Browse2
; OUTPUT  OPCODE  FILE_PATH| SPEED | INSKIP | WRAPAROUND (1=ON)
asig, asigR FilePlay2 Sfile2, 1, 0, 1                        ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                              ; END OF 'IF'...'THEN' BRANCHING
kSwitch   changed   gkFFTattributes                          ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                  ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                    ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                              ; END OF CONDITIONAL BRANCHING
START:                                                       ; LABEL
iFFTsize  table     0, i(gkFFTattributes)+1                  ; READ FFT ATTRIBUT FROM TABLE
ioverlap  table     1, i(gkFFTattributes)+1                  ; READ FFT ATTRIBUT FROM TABLE
iwinsize  table     2, i(gkFFTattributes)+1                  ; READ FFT ATTRIBUT FROM TABLE
iwintype  table     3, i(gkFFTattributes)+1                  ; READ FFT ATTRIBUT FROM TABLE

fsig1     pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
; OUTPUT OPCODE  INPUT | FREEZE_AMPLITUDES | FREEZE_FREQUECIES
fsig2     pvsfreeze fsig1, gkfreeza, gkfreezf                ; FREEZE AMPLITUDES OR FREQUENCIES (OR NEITHER) ACCORDING TO THE SWITCHES gkfreeza AND gkfreezf
; OUTPUT OPCODE  INPUT
aresyn    pvsynth   fsig2                                    ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          rireturn                                           ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aresyn * gkOutGain)*2.6, (aresyn * gkOutGain)*2.6 ; SEND THE RESCALED, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 30  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
